import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

import '../../data/db/database.dart';
import '../../data/db/database_provider.dart';

const _kUserNameKey = 'abhyas_user_name';
const _kTutorialSeenKey = 'abhyas_tutorial_seen';

class UserProfileState {
  const UserProfileState({
    this.userName = '',
    this.hasSeenTutorial = true,
    this.loaded = false,
  });

  final String userName;
  final bool hasSeenTutorial;
  final bool loaded;

  UserProfileState copyWith({
    String? userName,
    bool? hasSeenTutorial,
    bool? loaded,
  }) =>
      UserProfileState(
        userName: userName ?? this.userName,
        hasSeenTutorial: hasSeenTutorial ?? this.hasSeenTutorial,
        loaded: loaded ?? this.loaded,
      );
}

/// Returns true if the local SQLite database already contains user data from
/// a previous install/session (habits, categories, logs, subjects, doubts, or exam goals).
Future<bool> hasExistingUserData(AppDatabase db) async {
  const tables = [
    'habits',
    'categories',
    'habit_logs',
    'subjects',
    'study_doubts',
    'exam_goals',
  ];
  for (final table in tables) {
    final rows = await db.customSelect('SELECT 1 FROM $table LIMIT 1').get();
    if (rows.isNotEmpty) return true;
  }
  return false;
}

class UserProfileController extends Notifier<UserProfileState> {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  UserProfileState build() {
    _load();
    return const UserProfileState();
  }

  Future<void> _load() async {
    try {
      final db = ref.read(appDatabaseProvider);
      final device = await (db.select(db.deviceStateTable)
            ..where((t) => t.id.equals('local')))
          .getSingleOrNull();

      var name = device?.userName ?? '';
      var seen = device?.hasSeenTutorial ?? false;

      // Migrate any legacy values stored only in FlutterSecureStorage.
      String legacyName = '';
      bool legacySeen = false;
      try {
        legacyName = (await _storage.read(key: _kUserNameKey) ?? '').trim();
        legacySeen = (await _storage.read(key: _kTutorialSeenKey)) == 'true';
      } catch (_) {}

      if (name.isEmpty && legacyName.isNotEmpty) {
        name = legacyName;
      }

      final hasData = seen ? true : await hasExistingUserData(db);
      final effectiveSeen = seen || legacySeen || name.isNotEmpty || hasData;

      if (effectiveSeen != seen || name != (device?.userName ?? '')) {
        await _persistToDb(
          db,
          userName: name,
          hasSeenTutorial: effectiveSeen,
        );
      }

      state = UserProfileState(
        userName: name,
        hasSeenTutorial: effectiveSeen,
        loaded: true,
      );
    } catch (_) {
      // Safe fallback in unit/widget tests without secure storage or DB channel.
      state = const UserProfileState(
        userName: '',
        hasSeenTutorial: true,
        loaded: true,
      );
    }
  }

  Future<void> _persistToDb(
    AppDatabase db, {
    String? userName,
    bool? hasSeenTutorial,
  }) async {
    final existing = await (db.select(db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();

    if (existing == null) {
      await db.into(db.deviceStateTable).insert(
            DeviceStateTableCompanion.insert(
              id: 'local',
              deviceId: const Uuid().v4(),
              userName: Value(userName ?? ''),
              hasSeenTutorial: Value(hasSeenTutorial ?? false),
            ),
            mode: InsertMode.insertOrReplace,
          );
    } else {
      await (db.update(db.deviceStateTable)..where((t) => t.id.equals('local')))
          .write(
        DeviceStateTableCompanion(
          userName:
              userName != null ? Value(userName) : const Value.absent(),
          hasSeenTutorial: hasSeenTutorial != null
              ? Value(hasSeenTutorial)
              : const Value.absent(),
        ),
      );
    }
  }

  Future<void> setUserName(String name) async {
    final trimmed = name.trim();
    state = state.copyWith(userName: trimmed);
    try {
      final db = ref.read(appDatabaseProvider);
      await _persistToDb(db, userName: trimmed);
    } catch (_) {}
    try {
      await _storage.write(key: _kUserNameKey, value: trimmed);
    } catch (_) {}
  }

  Future<void> markTutorialSeen() async {
    state = state.copyWith(hasSeenTutorial: true);
    try {
      final db = ref.read(appDatabaseProvider);
      await _persistToDb(db, hasSeenTutorial: true);
    } catch (_) {}
    try {
      await _storage.write(key: _kTutorialSeenKey, value: 'true');
    } catch (_) {}
  }
}

final userProfileProvider =
    NotifierProvider<UserProfileController, UserProfileState>(
  UserProfileController.new,
);
