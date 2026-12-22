import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/errors.dart';
import 'firebase_config_parser.dart';
import 'firestore_codec.dart';
import 'sync_backend.dart';

class FirebaseRestBackend implements SyncBackend {
  FirebaseRestBackend({
    Dio? dio,
    FlutterSecureStorage? storage,
  })  : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 15),
                receiveTimeout: const Duration(seconds: 20),
              ),
            ),
        _storage = storage ?? const FlutterSecureStorage();

  final Dio _dio;
  final FlutterSecureStorage _storage;

  static const _kRefreshTokenKey = 'sync_refresh_token';
  static const _kUidKey = 'sync_uid';
  static const _kEmailKey = 'sync_email';
  static const _kConfigKey = 'sync_firebase_config';

  // ID token stays in memory only (Section 10.3).
  String? _idToken;
  DateTime? _idTokenExpiryUtc;
  String? _uid;
  String? _email;

  Future<void> saveConfig(FirebaseWebConfig config) =>
      _storage.write(key: _kConfigKey, value: jsonEncode(config.toJson()));

  Future<FirebaseWebConfig?> loadSavedConfig() async {
    final raw = await _storage.read(key: _kConfigKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final cfg = FirebaseWebConfig.fromJson(map);
      return cfg.apiKey.isNotEmpty && cfg.projectId.isNotEmpty ? cfg : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSavedConfig() async {
    await signOut();
    await _storage.delete(key: _kConfigKey);
  }

  @override
  Future<void> testConnection(FirebaseWebConfig config) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        'https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=${config.apiKey}',
        data: {
          'email': 'connection-check@invalid.local',
          'password': 'dummy-password-check',
          'returnSecureToken': false,
        },
      );
    } on DioException catch (e) {
      final code = _extractFirebaseErrorCode(e);
      if (code == 'EMAIL_NOT_FOUND' || code == 'INVALID_LOGIN_CREDENTIALS') {
        return; // Key & project are valid (Section 10.1)
      }
      throw Exception(mapFirebaseError(code, statusCode: e.response?.statusCode));
    }
  }

  @override
  Future<SyncAuthSession> signUp({
    required FirebaseWebConfig config,
    required String email,
    required String password,
  }) async {
    return _authRequest(
      url:
          'https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=${config.apiKey}',
      email: email,
      password: password,
    );
  }

  @override
  Future<SyncAuthSession> signIn({
    required FirebaseWebConfig config,
    required String email,
    required String password,
  }) async {
    return _authRequest(
      url:
          'https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=${config.apiKey}',
      email: email,
      password: password,
    );
  }

  Future<SyncAuthSession> _authRequest({
    required String url,
    required String email,
    required String password,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        url,
        data: {
          'email': email,
          'password': password,
          'returnSecureToken': true,
        },
      );
      final data = res.data ?? const {};
      final idToken = data['idToken'] as String? ?? '';
      final refreshToken = data['refreshToken'] as String? ?? '';
      final uid = data['localId'] as String? ?? '';
      final expiresSec = int.tryParse('${data['expiresIn'] ?? 3600}') ?? 3600;

      _idToken = idToken;
      _idTokenExpiryUtc =
          DateTime.now().toUtc().add(Duration(seconds: expiresSec));
      _uid = uid;
      _email = email;

      await _storage.write(key: _kRefreshTokenKey, value: refreshToken);
      await _storage.write(key: _kUidKey, value: uid);
      await _storage.write(key: _kEmailKey, value: email);

      return SyncAuthSession(uid: uid, email: email);
    } on DioException catch (e) {
      throw SyncError(
        mapFirebaseError(
          _extractFirebaseErrorCode(e),
          statusCode: e.response?.statusCode,
        ),
        e,
      );
    }
  }

  @override
  Future<void> sendPasswordReset({
    required FirebaseWebConfig config,
    required String email,
  }) async {
    try {
      await _dio.post<void>(
        'https://identitytoolkit.googleapis.com/v1/accounts:sendOobCode?key=${config.apiKey}',
        data: {'requestType': 'PASSWORD_RESET', 'email': email},
      );
    } on DioException catch (e) {
      throw SyncError(
        mapFirebaseError(
          _extractFirebaseErrorCode(e),
          statusCode: e.response?.statusCode,
        ),
        e,
      );
    }
  }

  @override
  Future<SyncAuthSession?> restoreSession(FirebaseWebConfig config) async {
    final refresh = await _storage.read(key: _kRefreshTokenKey);
    final uid = await _storage.read(key: _kUidKey);
    final email = await _storage.read(key: _kEmailKey);
    if (refresh == null || refresh.isEmpty || uid == null || email == null) {
      return null;
    }
    _uid = uid;
    _email = email;
    await _refreshIdToken(config, refresh);
    return SyncAuthSession(uid: uid, email: email);
  }

  Future<String> _ensureIdToken(FirebaseWebConfig config) async {
    final now = DateTime.now().toUtc();
    // Refresh proactively 5 minutes before expiry (Section 10.3).
    if (_idToken != null &&
        _idTokenExpiryUtc != null &&
        _idTokenExpiryUtc!.subtract(const Duration(minutes: 5)).isAfter(now)) {
      return _idToken!;
    }
    final refresh = await _storage.read(key: _kRefreshTokenKey);
    if (refresh == null || refresh.isEmpty) {
      throw const SyncError('Not signed in.');
    }
    return _refreshIdToken(config, refresh);
  }

  Future<String> _refreshIdToken(
    FirebaseWebConfig config,
    String refreshToken,
  ) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        'https://securetoken.googleapis.com/v1/token?key=${config.apiKey}',
        data: {
          'grant_type': 'refresh_token',
          'refresh_token': refreshToken,
        },
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      final data = res.data ?? const {};
      final idToken = data['id_token'] as String? ?? '';
      final nextRefresh = data['refresh_token'] as String? ?? refreshToken;
      final expiresSec = int.tryParse('${data['expires_in'] ?? 3600}') ?? 3600;
      _idToken = idToken;
      _idTokenExpiryUtc =
          DateTime.now().toUtc().add(Duration(seconds: expiresSec));
      await _storage.write(key: _kRefreshTokenKey, value: nextRefresh);
      return idToken;
    } on DioException catch (e) {
      throw SyncError(
        mapFirebaseError(
          _extractFirebaseErrorCode(e),
          statusCode: e.response?.statusCode,
        ),
        e,
      );
    }
  }

  @override
  Future<void> signOut() async {
    _idToken = null;
    _idTokenExpiryUtc = null;
    _uid = null;
    _email = null;
    await _storage.delete(key: _kRefreshTokenKey);
    await _storage.delete(key: _kUidKey);
    await _storage.delete(key: _kEmailKey);
  }

  @override
  Future<void> deleteAccount(FirebaseWebConfig config) async {
    final token = await _ensureIdToken(config);
    try {
      await _dio.post<void>(
        'https://identitytoolkit.googleapis.com/v1/accounts:delete?key=${config.apiKey}',
        data: {'idToken': token},
      );
      await signOut();
    } on DioException catch (e) {
      throw SyncError(
        mapFirebaseError(
          _extractFirebaseErrorCode(e),
          statusCode: e.response?.statusCode,
        ),
        e,
      );
    }
  }

  Future<Response<T>> _withAuthRetry<T>(
    FirebaseWebConfig config,
    Future<Response<T>> Function(String token) call,
  ) async {
    var token = await _ensureIdToken(config);
    try {
      return await call(token);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        final refresh = await _storage.read(key: _kRefreshTokenKey);
        if (refresh != null && refresh.isNotEmpty) {
          token = await _refreshIdToken(config, refresh);
          return call(token);
        }
      }
      rethrow;
    }
  }

  @override
  Future<void> testFirestoreRead(FirebaseWebConfig config) async {
    final uid = _uid;
    if (uid == null) throw const SyncError('Not signed in.');
    try {
      await _withAuthRetry<Map<String, dynamic>>(
        config,
        (token) => _dio.get<Map<String, dynamic>>(
          'https://firestore.googleapis.com/v1/projects/${config.projectId}/databases/(default)/documents/users/$uid/settings/app',
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        ),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return; // Empty user doc is fine; rules allowed the read!
      }
      throw SyncError(
        mapFirebaseError(
          _extractFirebaseErrorCode(e),
          statusCode: e.response?.statusCode,
        ),
        e,
      );
    }
  }

  @override
  Future<void> commitWrites({
    required FirebaseWebConfig config,
    required String collection,
    required List<RemoteDocument> writes,
  }) async {
    final uid = _uid;
    if (uid == null) throw const SyncError('Not signed in.');
    if (writes.isEmpty) return;

    final docPrefix =
        'projects/${config.projectId}/databases/(default)/documents/users/$uid/$collection';

    for (var i = 0; i < writes.length; i += 200) {
      final chunk = writes.sublist(i, (i + 200).clamp(0, writes.length));
      final body = {
        'writes': [
          for (final w in chunk)
            {
              'update': {
                'name': '$docPrefix/${w.id}',
                'fields': FirestoreCodec.encodeDocumentFields(w.data),
              },
            },
        ],
      };

      try {
        await _withAuthRetry<Map<String, dynamic>>(
          config,
          (token) => _dio.post<Map<String, dynamic>>(
            'https://firestore.googleapis.com/v1/projects/${config.projectId}/databases/(default)/documents:commit',
            data: body,
            options: Options(headers: {'Authorization': 'Bearer $token'}),
          ),
        );
      } on DioException catch (e) {
        throw SyncError(
          mapFirebaseError(
            _extractFirebaseErrorCode(e),
            statusCode: e.response?.statusCode,
          ),
          e,
        );
      }
    }
  }

  @override
  Future<List<RemoteDocument>> pullUpdated({
    required FirebaseWebConfig config,
    required String collection,
    required int afterUpdatedAt,
    int pageSize = 200,
  }) async {
    final uid = _uid;
    if (uid == null) throw const SyncError('Not signed in.');

    final parent =
        'projects/${config.projectId}/databases/(default)/documents/users/$uid';
    final query = {
      'structuredQuery': {
        'from': [
          {'collectionId': collection},
        ],
        'where': {
          'fieldFilter': {
            'field': {'fieldPath': 'updatedAt'},
            'op': 'GREATER_THAN',
            'value': FirestoreCodec.encodeValue(afterUpdatedAt),
          },
        },
        'orderBy': [
          {
            'field': {'fieldPath': 'updatedAt'},
            'direction': 'ASCENDING',
          },
        ],
        'limit': pageSize,
      },
    };

    try {
      final res = await _withAuthRetry<List<dynamic>>(
        config,
        (token) => _dio.post<List<dynamic>>(
          'https://firestore.googleapis.com/v1/$parent:runQuery',
          data: query,
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        ),
      );

      final items = res.data ?? const [];
      final docs = <RemoteDocument>[];
      for (final entry in items) {
        if (entry is! Map) continue;
        final doc = entry['document'];
        if (doc is! Map) continue;
        final name = (doc['name'] ?? '').toString();
        final id = name.split('/').last;
        final fields = doc['fields'] is Map
            ? Map<String, dynamic>.from(doc['fields'] as Map)
            : const <String, dynamic>{};
        docs.add(
          RemoteDocument(
            id: id,
            data: FirestoreCodec.decodeDocumentFields(fields),
          ),
        );
      }
      return docs;
    } on DioException catch (e) {
      throw SyncError(
        mapFirebaseError(
          _extractFirebaseErrorCode(e),
          statusCode: e.response?.statusCode,
        ),
        e,
      );
    }
  }

  String? get currentEmail => _email;
  String? get currentUid => _uid;

  static String _extractFirebaseErrorCode(DioException e) {
    final data = e.response?.data;
    if (data is Map) {
      final err = data['error'];
      if (err is Map) {
        return (err['message'] ?? err['status'] ?? '').toString();
      }
    }
    return '';
  }

  /// User-friendly error mapping with guide step hints (Section 10.5).
  static String mapFirebaseError(String code, {int? statusCode}) {
    if (code.contains('API_KEY_INVALID')) {
      return 'Invalid Firebase API key. Check Step 2 of the setup guide.';
    }
    if (code.contains('OPERATION_NOT_ALLOWED')) {
      return 'Email/Password sign-in is not enabled. Check Step 3 of the guide.';
    }
    if (code.contains('PERMISSION_DENIED') || statusCode == 403) {
      return 'Firestore permission denied. Publish the security rules in Step 5.';
    }
    if (code.contains('NOT_FOUND') || statusCode == 404) {
      return 'Firestore database not created yet. Check Step 4 of the guide.';
    }
    if (code.contains('EMAIL_EXISTS')) {
      return 'An account with this email already exists.';
    }
    if (code.contains('INVALID_LOGIN_CREDENTIALS') ||
        code.contains('EMAIL_NOT_FOUND') ||
        code.contains('INVALID_PASSWORD')) {
      return 'Incorrect email or password.';
    }
    if (code.contains('TOO_MANY_ATTEMPTS_TRY_LATER') || statusCode == 429) {
      return 'Too many attempts or quota reached. Please try again shortly.';
    }
    if (code.isNotEmpty) return 'Sync error: $code';
    return 'Network unavailable or request failed.';
  }
}
