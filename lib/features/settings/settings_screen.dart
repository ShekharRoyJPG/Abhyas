import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/app_settings.dart';
import '../../shared/widgets/cosmic_ui.dart';
import '../habits/pillars_manager_dialog.dart';
import '../onboarding/onboarding_screen.dart';
import '../onboarding/user_profile_provider.dart';
import '../sync_setup/sync_controller.dart';
import '../sync_setup/sync_setup_screen.dart';
import '../templates/templates_gallery_screen.dart';
import '../widgets/widgets_settings_screen.dart';
import 'appearance_settings_screen.dart';
import 'app_lock_screen.dart';
import 'app_lock_service.dart';
import 'data_settings_screen.dart';
import 'notification_settings_screen.dart';
import 'shortcuts_settings_screen.dart';
import 'streak_settings_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final profile = ref.watch(userProfileProvider);
    final scheme = Theme.of(context).colorScheme;
    final displayName = profile.userName.trim().isEmpty
        ? 'Abhyas Learner'
        : profile.userName.trim();
    final initial = displayName.substring(0, 1).toUpperCase();

    return Scaffold(
      body: CosmicBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.settings, color: scheme.primary, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Settings',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          'Customize your Abhyas experience',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GlassCard(
                glow: true,
                padding: const EdgeInsets.all(14),
                onTap: () => _editNameDialog(context, ref, profile.userName),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: scheme.primary,
                      child: Text(
                        initial,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            profile.userName.trim().isEmpty
                                ? 'Tap to set your name 💪'
                                : 'Keep going! 💪',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const _SettingsSectionTitle('Theme & Display'),
              GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.palette_outlined, color: scheme.primary),
                      title: const Text('Appearance'),
                      subtitle: Text(
                        '${settings.themeMode.name} · ${settings.fontFamilyKey} · ${settings.cardStyle.name}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              color: Color(settings.accentColor),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const AppearanceSettingsScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.widgets_outlined, color: scheme.primary),
                      title: const Text('Home-Screen Widgets (10)'),
                      subtitle: const Text(
                        'Configure Android widgets & refresh snapshot',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const WidgetsSettingsScreen(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _SettingsSectionTitle('Habits & Streaks'),
              GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.grid_view_rounded, color: scheme.primary),
                      title: const Text('Habit Categories'),
                      subtitle: const Text('Manage your pillars'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => showPillarsManagerDialog(context),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.local_fire_department,
                        color: Color(0xFFF97316),
                      ),
                      title: const Text('Habits & Streaks'),
                      subtitle: Text(
                        'Rollover: 0${settings.dayRolloverHour}:00 · Rest: ${settings.streakRule.allowedRestDaysPerWeek}/wk',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const StreakSettingsScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.auto_awesome_outlined, color: scheme.primary),
                      title: const Text('Starter Packs & Templates'),
                      subtitle: const Text(
                        'SSC CGL 2027, NEET/JEE, GATE, Fitness & more',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const TemplatesGalleryScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.rocket_launch_outlined, color: scheme.primary),
                      title: const Text('Setup Wizard (Onboarding)'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const OnboardingScreen(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _SettingsSectionTitle('Notifications'),
              GlassCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: Icon(Icons.notifications_active_outlined, color: scheme.primary),
                  title: const Text('Notifications & Reminders'),
                  subtitle: Text(
                    'Snooze: ${settings.defaultSnoozeMinutes}m · Quiet hours: ${settings.quietHoursStart != null ? 'On' : 'Off'}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const NotificationSettingsScreen(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SettingsSectionTitle('Data & Backup'),
              GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.cloud_upload_outlined, color: scheme.primary),
                      title: const Text('Data, Backups & Export'),
                      subtitle: const Text(
                        'JSON backup, CSV export, import & restore',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const DataSettingsScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.cloud_outlined, color: scheme.primary),
                      title: const Text('Cloud Sync (Bring Your Own Firebase)'),
                      subtitle: Text(
                        ref.watch(syncControllerProvider).email ??
                            'Optional · Local-first',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const SyncSetupScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.lock_outline, color: scheme.primary),
                      title: const Text('App Lock (PIN)'),
                      subtitle: Text(
                        ref.watch(appLockProvider).isEnabled ? 'Enabled' : 'Off',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => showAppLockDialog(context, ref),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.keyboard_outlined, color: scheme.primary),
                      title: const Text('Keyboard Shortcuts'),
                      subtitle: const Text('Ctrl+K palette, Ctrl+1–4, ? help'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ShortcutsSettingsScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/icons/abhyas-icon-1024.png',
                          width: 28,
                          height: 28,
                        ),
                      ),
                      title: const Text('About ${AppConstants.appName}'),
                      subtitle: const Text(
                        '${AppConstants.appTagline} · Made with care by ${AppConstants.developerName}',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _showAbhyasAbout(context),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Text(
                    'Made with care by ${AppConstants.developerName}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _editNameDialog(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) async {
    final ctrl = TextEditingController(text: currentName);
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Your Name'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Name for greeting',
            hintText: 'e.g. Shekhar',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (saved == true) {
      await ref.read(userProfileProvider.notifier).setUserName(ctrl.text);
    }
    ctrl.dispose();
  }

  Future<void> _showAbhyasAbout(BuildContext context) async {
    final info = await PackageInfo.fromPlatform();
    if (!context.mounted) return;
    final versionLabel = info.buildNumber.isNotEmpty
        ? 'v${info.version} (${info.buildNumber})'
        : 'v${info.version}';

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
        return AlertDialog(
          title: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/icons/abhyas-icon-1024.png',
                  width: 44,
                  height: 44,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(AppConstants.appName),
                    Text(
                      '${AppConstants.appTagline} · $versionLabel',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Made with care by ${AppConstants.developerName}'),
              const SizedBox(height: 12),
              Text(
                AppConstants.privacyStatement,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    icon: const Icon(Icons.mail_outline, size: 18),
                    label: const Text('Send feedback'),
                    onPressed: () {
                      launchUrl(
                        Uri(
                          scheme: 'mailto',
                          path: AppConstants.feedbackEmail,
                          queryParameters: {
                            'subject': '${AppConstants.appName} Feedback ($versionLabel)',
                          },
                        ),
                      );
                    },
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                      showLicensePage(
                        context: context,
                        applicationName: AppConstants.appName,
                        applicationVersion: versionLabel,
                        applicationIcon: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              'assets/icons/abhyas-icon-1024.png',
                              width: 56,
                              height: 56,
                            ),
                          ),
                        ),
                      );
                    },
                    child: const Text('Open-source licences'),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  const _SettingsSectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      ),
    );
  }
}
