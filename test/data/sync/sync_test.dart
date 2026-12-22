import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/core/utils/date_keys.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/repositories/habit_repository.dart';
import 'package:habit_tracker/data/sync/firebase_config_parser.dart';
import 'package:habit_tracker/data/sync/firestore_codec.dart';
import 'package:habit_tracker/data/sync/sync_backend.dart';
import 'package:habit_tracker/data/sync/sync_engine.dart';
import 'package:habit_tracker/data/sync/sync_merge.dart';
import 'package:habit_tracker/domain/models/habit.dart';

class _FakeSyncBackend implements SyncBackend {
  final Map<String, List<RemoteDocument>> store = {};

  @override
  Future<void> commitWrites({
    required FirebaseWebConfig config,
    required String collection,
    required List<RemoteDocument> writes,
  }) async {
    final list = store.putIfAbsent(collection, () => []);
    for (final w in writes) {
      list.removeWhere((e) => e.id == w.id);
      list.add(w);
    }
  }

  @override
  Future<List<RemoteDocument>> pullUpdated({
    required FirebaseWebConfig config,
    required String collection,
    required int afterUpdatedAt,
    int pageSize = 200,
  }) async {
    final list = store[collection] ?? const [];
    return list
        .where((d) => ((d.data['updatedAt'] as num?)?.toInt() ?? 0) > afterUpdatedAt)
        .toList();
  }

  @override
  Future<void> deleteAccount(FirebaseWebConfig config) async {}

  @override
  Future<SyncAuthSession?> restoreSession(FirebaseWebConfig config) async =>
      const SyncAuthSession(uid: 'u1', email: 'test@example.com');

  @override
  Future<void> sendPasswordReset({
    required FirebaseWebConfig config,
    required String email,
  }) async {}

  @override
  Future<SyncAuthSession> signIn({
    required FirebaseWebConfig config,
    required String email,
    required String password,
  }) async =>
      const SyncAuthSession(uid: 'u1', email: 'test@example.com');

  @override
  Future<void> signOut() async {}

  @override
  Future<SyncAuthSession> signUp({
    required FirebaseWebConfig config,
    required String email,
    required String password,
  }) async =>
      const SyncAuthSession(uid: 'u1', email: 'test@example.com');

  @override
  Future<void> testConnection(FirebaseWebConfig config) async {}

  @override
  Future<void> testFirestoreRead(FirebaseWebConfig config) async {}
}

void main() {
  group('FirebaseConfigParser', () {
    test('parses JS snippet with trailing commas, single and curly quotes', () {
      const snippet = '''
      const firebaseConfig = {
        apiKey: ‘AIzaSyTestKey123’,
        authDomain: 'my-app.firebaseapp.com',
        projectId: "my-habit-proj",
        appId: "1:123:web:abc",
      };
      ''';
      final cfg = FirebaseConfigParser.parse(snippet);
      expect(cfg.apiKey, 'AIzaSyTestKey123');
      expect(cfg.projectId, 'my-habit-proj');
      expect(cfg.authDomain, 'my-app.firebaseapp.com');
      expect(cfg.appId, '1:123:web:abc');
    });

    test('rejects missing apiKey or projectId', () {
      expect(
        () => FirebaseConfigParser.parse('{"apiKey": "abc"}'),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('FirestoreCodec', () {
    test('round-trips all primitive and nested types', () {
      final ts = DateTime.utc(2027, 1, 15, 12, 30);
      final input = {
        'str': 'hello',
        'intVal': 42,
        'dblVal': 87.5,
        'boolVal': true,
        'nullVal': null,
        'tsVal': ts,
        'arr': ['a', 1, false],
        'nested': {'k': 'v'},
      };
      final encoded = FirestoreCodec.encodeDocumentFields(input);
      final decoded = FirestoreCodec.decodeDocumentFields(encoded);
      expect(decoded['str'], 'hello');
      expect(decoded['intVal'], 42);
      expect(decoded['dblVal'], 87.5);
      expect(decoded['boolVal'], isTrue);
      expect(decoded['nullVal'], isNull);
      expect(decoded['tsVal'], ts);
      expect(decoded['arr'], ['a', 1, false]);
      expect(decoded['nested'], {'k': 'v'});
    });
  });

  group('SyncMerge & SyncEngine', () {
    test('resolves LWW by updatedAt with deviceId tie-break', () {
      expect(
        SyncMerge.resolve(
          localUpdatedAt: 100,
          localDeviceId: 'a',
          remoteUpdatedAt: 200,
          remoteDeviceId: 'a',
        ),
        MergeWinner.remote,
      );
      expect(
        SyncMerge.resolve(
          localUpdatedAt: 100,
          localDeviceId: 'b',
          remoteUpdatedAt: 100,
          remoteDeviceId: 'a',
        ),
        MergeWinner.local,
      );
    });

    test('pushes dirty habit from device 1 and pulls onto device 2', () async {
      final fakeBackend = _FakeSyncBackend();
      const cfg = FirebaseWebConfig(apiKey: 'k', projectId: 'p');
      final todayKey = DateKeys.todayKey(DateTime.now(), 4);

      final db1 = AppDatabase.inMemory();
      await HabitRepository(db1).upsertHabit(
        Habit(
          id: 'h-sync-1',
          name: 'Synced Habit',
          iconKey: 'check',
          colorValue: 0xFF4F46E5,
          startDate: todayKey,
        ),
      );

      final pushSummary = await SyncEngine(db1, fakeBackend).syncNow(cfg);
      expect(pushSummary.uploaded, greaterThanOrEqualTo(1));

      final db2 = AppDatabase.inMemory();
      final pullSummary = await SyncEngine(db2, fakeBackend).syncNow(cfg);
      expect(pullSummary.downloaded, greaterThanOrEqualTo(1));

      final syncedHabits = await db2.select(db2.habits).get();
      expect(syncedHabits.single.name, 'Synced Habit');
      expect(syncedHabits.single.isDirty, isFalse);

      await db1.close();
      await db2.close();
    });
  });
}
