import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/db/database_provider.dart';
import '../../data/sync/firebase_config_parser.dart';
import '../../data/sync/firebase_rest_backend.dart';
import '../../data/sync/sync_engine.dart';

enum SyncSetupStage {
  notConfigured,
  configSaved,
  signedOut,
  signedIn,
}

enum SyncIndicatorStatus {
  localOnly,
  synced,
  syncing,
  offline,
  error,
}

class SyncState {
  const SyncState({
    this.stage = SyncSetupStage.notConfigured,
    this.indicator = SyncIndicatorStatus.localOnly,
    this.config,
    this.email,
    this.lastSyncAt,
    this.lastMessage,
    this.wifiOnly = false,
    this.logs = const [],
  });

  final SyncSetupStage stage;
  final SyncIndicatorStatus indicator;
  final FirebaseWebConfig? config;
  final String? email;
  final DateTime? lastSyncAt;
  final String? lastMessage;
  final bool wifiOnly;
  final List<String> logs;

  SyncState copyWith({
    SyncSetupStage? stage,
    SyncIndicatorStatus? indicator,
    FirebaseWebConfig? config,
    bool clearConfig = false,
    String? email,
    bool clearEmail = false,
    DateTime? lastSyncAt,
    String? lastMessage,
    bool? wifiOnly,
    List<String>? logs,
  }) {
    return SyncState(
      stage: stage ?? this.stage,
      indicator: indicator ?? this.indicator,
      config: clearConfig ? null : (config ?? this.config),
      email: clearEmail ? null : (email ?? this.email),
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      lastMessage: lastMessage ?? this.lastMessage,
      wifiOnly: wifiOnly ?? this.wifiOnly,
      logs: logs ?? this.logs,
    );
  }
}

final firebaseRestBackendProvider = Provider<FirebaseRestBackend>((ref) {
  return FirebaseRestBackend();
});

class SyncController extends Notifier<SyncState> {
  @override
  SyncState build() {
    Future.microtask(_restore);
    return const SyncState();
  }

  FirebaseRestBackend get _backend => ref.read(firebaseRestBackendProvider);

  void _appendLog(String entry) {
    final stamp = DateTime.now().toIso8601String().substring(11, 19);
    final next = ['[$stamp] $entry', ...state.logs].take(20).toList();
    state = state.copyWith(logs: next, lastMessage: entry);
  }

  Future<void> _restore() async {
    try {
      final cfg = await _backend.loadSavedConfig();
      if (cfg == null) return;
      final session = await _backend.restoreSession(cfg);
      if (session != null) {
        state = state.copyWith(
          stage: SyncSetupStage.signedIn,
          indicator: SyncIndicatorStatus.synced,
          config: cfg,
          email: session.email,
        );
        _appendLog('Restored session for ${session.email}');
      } else {
        state = state.copyWith(
          stage: SyncSetupStage.signedOut,
          config: cfg,
        );
      }
    } catch (e) {
      _appendLog('Session restore skipped: $e');
    }
  }

  Future<void> saveConfig(FirebaseWebConfig config) async {
    await _backend.saveConfig(config);
    state = state.copyWith(
      stage: SyncSetupStage.configSaved,
      config: config,
    );
    _appendLog('Saved config for project ${config.projectId}');
  }

  Future<void> testConnection(FirebaseWebConfig config) async {
    await _backend.testConnection(config);
    _appendLog('Connection test succeeded (${config.projectId})');
  }

  Future<void> signIn(String email, String password) async {
    final cfg = state.config;
    if (cfg == null) return;
    final session = await _backend.signIn(
      config: cfg,
      email: email.trim(),
      password: password,
    );
    await _backend.testFirestoreRead(cfg);
    state = state.copyWith(
      stage: SyncSetupStage.signedIn,
      indicator: SyncIndicatorStatus.synced,
      email: session.email,
    );
    _appendLog('Signed in as ${session.email}');
    await syncNow();
  }

  Future<void> signUp(String email, String password) async {
    final cfg = state.config;
    if (cfg == null) return;
    final session = await _backend.signUp(
      config: cfg,
      email: email.trim(),
      password: password,
    );
    await _backend.testFirestoreRead(cfg);
    state = state.copyWith(
      stage: SyncSetupStage.signedIn,
      indicator: SyncIndicatorStatus.synced,
      email: session.email,
    );
    _appendLog('Created account ${session.email}');
    await syncNow();
  }

  Future<void> sendPasswordReset(String email) async {
    final cfg = state.config;
    if (cfg == null) return;
    await _backend.sendPasswordReset(config: cfg, email: email.trim());
    _appendLog('Sent password reset email to ${email.trim()}');
  }

  void setWifiOnly(bool value) {
    state = state.copyWith(wifiOnly: value);
    _appendLog(value ? 'Wi-Fi only sync enabled' : 'Wi-Fi only sync disabled');
  }

  Future<void> syncNow() async {
    final cfg = state.config;
    if (cfg == null || state.stage != SyncSetupStage.signedIn) return;

    if (state.wifiOnly) {
      try {
        final results = await Connectivity().checkConnectivity();
        final onWifiOrEthernet = results.contains(ConnectivityResult.wifi) ||
            results.contains(ConnectivityResult.ethernet);
        if (!onWifiOrEthernet) {
          state = state.copyWith(indicator: SyncIndicatorStatus.offline);
          _appendLog('Skipped sync: Wi-Fi only mode is enabled');
          return;
        }
      } catch (_) {
        // Proceed if connectivity check is unavailable in tests.
      }
    }

    state = state.copyWith(indicator: SyncIndicatorStatus.syncing);
    try {
      final engine = SyncEngine(ref.read(appDatabaseProvider), _backend);
      final summary = await engine.syncNow(cfg);
      state = state.copyWith(
        indicator: SyncIndicatorStatus.synced,
        lastSyncAt: summary.ranAtUtc,
      );
      _appendLog(
        'Synced: ↑${summary.uploaded} ↓${summary.downloaded} (conflicts: ${summary.conflictsResolved})',
      );
    } catch (e) {
      final msg = e.toString();
      state = state.copyWith(
        indicator: msg.contains('Network')
            ? SyncIndicatorStatus.offline
            : SyncIndicatorStatus.error,
      );
      _appendLog(msg);
    }
  }

  Future<void> signOut() async {
    await _backend.signOut();
    state = state.copyWith(
      stage: state.config != null
          ? SyncSetupStage.signedOut
          : SyncSetupStage.notConfigured,
      indicator: SyncIndicatorStatus.localOnly,
      clearEmail: true,
    );
    _appendLog('Signed out (local data kept)');
  }

  Future<void> changeProject() async {
    await _backend.clearSavedConfig();
    await SyncEngine(ref.read(appDatabaseProvider), _backend)
        .resetForNewProject();
    state = state.copyWith(
      stage: SyncSetupStage.notConfigured,
      indicator: SyncIndicatorStatus.localOnly,
      clearConfig: true,
      clearEmail: true,
    );
    _appendLog('Cleared project config; local rows marked dirty for new project');
  }

  Future<void> deleteAccount() async {
    final cfg = state.config;
    if (cfg == null) return;
    await _backend.deleteAccount(cfg);
    state = state.copyWith(
      stage: SyncSetupStage.signedOut,
      indicator: SyncIndicatorStatus.localOnly,
      clearEmail: true,
    );
    _appendLog('Deleted Firebase account (local data kept)');
  }
}

final syncControllerProvider = NotifierProvider<SyncController, SyncState>(
  SyncController.new,
);
