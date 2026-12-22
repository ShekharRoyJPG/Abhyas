import 'firebase_config_parser.dart';

class SyncAuthSession {
  const SyncAuthSession({
    required this.uid,
    required this.email,
  });

  final String uid;
  final String email;
}

class RemoteDocument {
  const RemoteDocument({
    required this.id,
    required this.data,
  });

  final String id;
  final Map<String, dynamic> data;
}

/// Abstract sync backend so REST or FlutterFire can be swapped cleanly (Section 3).
abstract class SyncBackend {
  Future<void> testConnection(FirebaseWebConfig config);

  Future<SyncAuthSession> signUp({
    required FirebaseWebConfig config,
    required String email,
    required String password,
  });

  Future<SyncAuthSession> signIn({
    required FirebaseWebConfig config,
    required String email,
    required String password,
  });

  Future<void> sendPasswordReset({
    required FirebaseWebConfig config,
    required String email,
  });

  Future<SyncAuthSession?> restoreSession(FirebaseWebConfig config);

  Future<void> signOut();

  Future<void> deleteAccount(FirebaseWebConfig config);

  Future<void> testFirestoreRead(FirebaseWebConfig config);

  /// Commits up to 200 writes per batch under `users/{uid}/{collection}/{id}`.
  Future<void> commitWrites({
    required FirebaseWebConfig config,
    required String collection,
    required List<RemoteDocument> writes,
  });

  /// Queries documents with `updatedAt > afterUpdatedAt`, ordered ascending.
  Future<List<RemoteDocument>> pullUpdated({
    required FirebaseWebConfig config,
    required String collection,
    required int afterUpdatedAt,
    int pageSize = 200,
  });
}
