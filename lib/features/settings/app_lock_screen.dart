import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import 'app_lock_service.dart';

/// Wraps the app router and locks on launch/resume when App Lock PIN is set.
class AppLockGate extends ConsumerStatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends ConsumerState<AppLockGate>
    with WidgetsBindingObserver {
  final _pinCtrl = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pinCtrl.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      ref.read(appLockProvider.notifier).lockIfEnabled();
    }
  }

  void _tryUnlock() {
    final ok =
        ref.read(appLockProvider.notifier).verifyAndUnlock(_pinCtrl.text.trim());
    if (ok) {
      _pinCtrl.clear();
      setState(() => _error = null);
    } else {
      setState(() => _error = 'Incorrect PIN');
    }
  }

  @override
  Widget build(BuildContext context) {
    final lockState = ref.watch(appLockProvider);
    if (!lockState.isLocked) return widget.child;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 40),
                  const SizedBox(height: 12),
                  Text(
                    'Unlock ${AppConstants.appName}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _pinCtrl,
                    obscureText: true,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: InputDecoration(
                      labelText: 'PIN',
                      errorText: _error,
                    ),
                    onSubmitted: (_) => _tryUnlock(),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _tryUnlock,
                      child: const Text('Unlock'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showAppLockDialog(BuildContext context, WidgetRef ref) async {
  final state = ref.read(appLockProvider);
  final pinCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  String? error;

  await showDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(state.isEnabled ? 'App Lock (PIN)' : 'Enable App Lock'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: pinCtrl,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'New PIN (4–6 digits)',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: confirmCtrl,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: 'Confirm PIN',
                errorText: error,
              ),
            ),
          ],
        ),
        actions: [
          if (state.isEnabled)
            TextButton(
              onPressed: () async {
                await ref.read(appLockProvider.notifier).disable();
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Disable'),
            ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final p = pinCtrl.text.trim();
              if (p.length < 4 || p.length > 6 || int.tryParse(p) == null) {
                setState(() => error = 'Enter a 4–6 digit numeric PIN');
                return;
              }
              if (p != confirmCtrl.text.trim()) {
                setState(() => error = 'PINs do not match');
                return;
              }
              await ref.read(appLockProvider.notifier).setPin(p);
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
            child: const Text('Save PIN'),
          ),
        ],
      ),
    ),
  );
  pinCtrl.dispose();
  confirmCtrl.dispose();
}
