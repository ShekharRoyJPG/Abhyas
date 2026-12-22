import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/sync/firebase_config_parser.dart';
import 'sync_controller.dart';

const String kFirestoreRulesSnippet = '''rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}''';

class SyncSetupScreen extends ConsumerStatefulWidget {
  const SyncSetupScreen({super.key});

  @override
  ConsumerState<SyncSetupScreen> createState() => _SyncSetupScreenState();
}

class _SyncSetupScreenState extends ConsumerState<SyncSetupScreen> {
  final _configCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String? _statusMsg;
  bool _busy = false;
  int _guideStep = 0;

  @override
  void dispose() {
    _configCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _runBusy(Future<void> Function() fn) async {
    setState(() {
      _busy = true;
      _statusMsg = null;
    });
    try {
      await fn();
    } catch (e) {
      setState(() => _statusMsg = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final syncState = ref.watch(syncControllerProvider);
    final ctrl = ref.read(syncControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cloud Sync (Bring Your Own Firebase)'),
        actions: [
          IconButton(
            tooltip: 'Setup Guide',
            icon: const Icon(Icons.help_outline),
            onPressed: () => _showGuideDialog(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.cloud_outlined),
              title: Text('Status: ${syncState.stage.name}'),
              subtitle: Text(
                syncState.email != null
                    ? 'Signed in as ${syncState.email} · Project: ${syncState.config?.projectId ?? ''}'
                    : (syncState.config != null
                        ? 'Project: ${syncState.config!.projectId}'
                        : 'Local-only mode. Configure your own Firebase project to sync.'),
              ),
              trailing: Chip(label: Text(syncState.indicator.name)),
            ),
          ),
          if (_statusMsg != null) ...[
            const SizedBox(height: 8),
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  _statusMsg!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          if (syncState.stage == SyncSetupStage.notConfigured) ...[
            Text(
              '1. Paste Firebase Web Config',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _configCtrl,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: 'const firebaseConfig = { apiKey: "...", projectId: "..." };',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: [
                OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () => _runBusy(() async {
                            final cfg =
                                FirebaseConfigParser.parse(_configCtrl.text);
                            await ctrl.testConnection(cfg);
                            setState(() => _statusMsg =
                                'Connection OK for ${cfg.projectId}');
                          }),
                  child: const Text('Test Connection'),
                ),
                FilledButton(
                  onPressed: _busy
                      ? null
                      : () => _runBusy(() async {
                            final cfg =
                                FirebaseConfigParser.parse(_configCtrl.text);
                            await ctrl.saveConfig(cfg);
                          }),
                  child: const Text('Save Config'),
                ),
              ],
            ),
          ],
          if (syncState.stage == SyncSetupStage.configSaved ||
              syncState.stage == SyncSetupStage.signedOut) ...[
            Text(
              '2. Sign In or Create Account',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton(
                  onPressed: _busy
                      ? null
                      : () => _runBusy(
                            () => ctrl.signIn(
                              _emailCtrl.text,
                              _passwordCtrl.text,
                            ),
                          ),
                  child: const Text('Sign In'),
                ),
                FilledButton.tonal(
                  onPressed: _busy
                      ? null
                      : () => _runBusy(
                            () => ctrl.signUp(
                              _emailCtrl.text,
                              _passwordCtrl.text,
                            ),
                          ),
                  child: const Text('Create Account'),
                ),
                TextButton(
                  onPressed: _busy
                      ? null
                      : () => _runBusy(
                            () => ctrl.sendPasswordReset(_emailCtrl.text),
                          ),
                  child: const Text('Forgot Password'),
                ),
                TextButton(
                  onPressed: _busy ? null : ctrl.changeProject,
                  child: const Text('Change Project'),
                ),
              ],
            ),
          ],
          if (syncState.stage == SyncSetupStage.signedIn) ...[
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: _busy ? null : ctrl.syncNow,
                  icon: const Icon(Icons.sync),
                  label: const Text('Sync Now'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    final cfg = syncState.config;
                    if (cfg == null) return;
                    Clipboard.setData(ClipboardData(text: cfg.toPrettyJson()));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Copied Firebase config')),
                    );
                  },
                  icon: const Icon(Icons.copy),
                  label: const Text('Copy Config'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    final cfg = syncState.config;
                    if (cfg == null) return;
                    showDialog<void>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Share Config via QR'),
                        content: SizedBox(
                          width: 240,
                          height: 240,
                          child: QrImageView(data: cfg.toPrettyJson()),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.qr_code),
                  label: const Text('Show QR'),
                ),
                TextButton(
                  onPressed: ctrl.signOut,
                  child: const Text('Sign Out'),
                ),
                TextButton(
                  onPressed: ctrl.changeProject,
                  child: const Text('Disconnect / Change Project'),
                ),
                TextButton(
                  onPressed: ctrl.deleteAccount,
                  child: const Text('Delete Account'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Sync over Wi-Fi / Ethernet only'),
              value: syncState.wifiOnly,
              onChanged: ctrl.setWifiOnly,
            ),
          ],
          const SizedBox(height: 16),
          if (syncState.logs.isNotEmpty) ...[
            Text(
              'Sync Log (Last 20)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final log in syncState.logs)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          log,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _showGuideDialog(context),
            icon: const Icon(Icons.menu_book_outlined),
            label: const Text('Open 8-Step Firebase Setup Guide'),
          ),
        ],
      ),
    );
  }

  void _showGuideDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Firebase Setup Guide'),
          content: SizedBox(
            width: 520,
            height: 460,
            child: Stepper(
              currentStep: _guideStep,
              onStepTapped: (i) => setState(() => _guideStep = i),
              onStepContinue: () {
                if (_guideStep < 7) {
                  setState(() => _guideStep += 1);
                } else {
                  Navigator.of(ctx).pop();
                }
              },
              onStepCancel: () {
                if (_guideStep > 0) setState(() => _guideStep -= 1);
              },
              steps: [
                Step(
                  title: const Text('1. Create Firebase Project'),
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Create a free Spark-plan project in Firebase Console.'),
                      TextButton(
                        onPressed: () => launchUrl(
                          Uri.parse('https://console.firebase.google.com/'),
                        ),
                        child: const Text('Open Firebase Console'),
                      ),
                    ],
                  ),
                ),
                const Step(
                  title: Text('2. Add a Web App & Copy Config'),
                  content: Text(
                    'Project settings → Your apps → Add Web app. Copy the firebaseConfig snippet (works on both Android & Windows via REST).',
                  ),
                ),
                const Step(
                  title: Text('3. Enable Email/Password Auth'),
                  content: Text(
                    'Build → Authentication → Get started → Sign-in method → Enable Email/Password.',
                  ),
                ),
                const Step(
                  title: Text('4. Create Firestore Database'),
                  content: Text(
                    'Build → Firestore Database → Create database → Start in production mode.',
                  ),
                ),
                Step(
                  title: const Text('5. Publish Security Rules'),
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SelectableText(kFirestoreRulesSnippet),
                      TextButton.icon(
                        onPressed: () {
                          Clipboard.setData(
                            const ClipboardData(text: kFirestoreRulesSnippet),
                          );
                        },
                        icon: const Icon(Icons.copy),
                        label: const Text('Copy Rules'),
                      ),
                    ],
                  ),
                ),
                const Step(
                  title: Text('6. Paste Config & Test Connection'),
                  content: Text(
                    'Paste the config in this screen, tap Test Connection, then Create Account.',
                  ),
                ),
                const Step(
                  title: Text('7. Set Up Second Device'),
                  content: Text(
                    'Copy config or scan QR on your other device and sign in with the same account.',
                  ),
                ),
                const Step(
                  title: Text('8. Security Note'),
                  content: Text(
                    'The Firebase API key only identifies the project and is not a secret; the Firestore security rules protect your data.',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }
}
