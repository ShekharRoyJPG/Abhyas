import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const _kAppLockPinKey = 'abhyas_app_lock_pin';

class AppLockState {
  const AppLockState({
    this.isEnabled = false,
    this.isLocked = false,
  });

  final bool isEnabled;
  final bool isLocked;

  AppLockState copyWith({bool? isEnabled, bool? isLocked}) => AppLockState(
        isEnabled: isEnabled ?? this.isEnabled,
        isLocked: isLocked ?? this.isLocked,
      );
}

class AppLockController extends Notifier<AppLockState> {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  String? _cachedPin;

  @override
  AppLockState build() {
    _loadInitial();
    return const AppLockState();
  }

  Future<void> _loadInitial() async {
    try {
      final pin = await _storage.read(key: _kAppLockPinKey);
      _cachedPin = pin;
      final enabled = pin != null && pin.isNotEmpty;
      state = AppLockState(isEnabled: enabled, isLocked: enabled);
    } catch (_) {
      // Safe fallback in widget tests without secure storage channel.
      state = const AppLockState(isEnabled: false, isLocked: false);
    }
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _kAppLockPinKey, value: pin);
    _cachedPin = pin;
    state = const AppLockState(isEnabled: true, isLocked: false);
  }

  Future<void> disable() async {
    await _storage.delete(key: _kAppLockPinKey);
    _cachedPin = null;
    state = const AppLockState(isEnabled: false, isLocked: false);
  }

  bool verifyAndUnlock(String input) {
    if (_cachedPin == null || _cachedPin!.isEmpty) {
      state = state.copyWith(isLocked: false);
      return true;
    }
    if (input == _cachedPin) {
      state = state.copyWith(isLocked: false);
      return true;
    }
    return false;
  }

  void lockIfEnabled() {
    if (state.isEnabled) {
      state = state.copyWith(isLocked: true);
    }
  }
}

final appLockProvider =
    NotifierProvider<AppLockController, AppLockState>(AppLockController.new);
