import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/app_settings.dart';

class StreakSettingsScreen extends ConsumerWidget {
  const StreakSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final repo = ref.read(settingsRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Habits & Streaks')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<int>(
            initialValue: settings.dayRolloverHour.clamp(0, 6),
            decoration: const InputDecoration(
              labelText: 'Logical day rollover hour',
              helperText:
                  'Before this hour, late-night study still counts as yesterday (e.g. 4–6 a.m.).',
              border: OutlineInputBorder(),
            ),
            items: [
              for (var h = 0; h <= 6; h++)
                DropdownMenuItem(value: h, child: Text('0$h:00')),
            ],
            onChanged: (v) {
              if (v != null) repo.updateSettings(dayRolloverHour: v);
            },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            initialValue: settings.weekStartsOn,
            decoration: const InputDecoration(
              labelText: 'Week starts on',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: DateTime.monday, child: Text('Monday')),
              DropdownMenuItem(value: DateTime.sunday, child: Text('Sunday')),
            ],
            onChanged: (v) {
              if (v != null) repo.updateSettings(weekStartsOn: v);
            },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            initialValue: settings.streakRule.allowedRestDaysPerWeek.clamp(0, 3),
            decoration: const InputDecoration(
              labelText: 'Rest-day allowance per week',
              border: OutlineInputBorder(),
            ),
            items: [
              for (var n = 0; n <= 3; n++)
                DropdownMenuItem(value: n, child: Text('$n days / week')),
            ],
            onChanged: (v) {
              if (v != null) repo.updateSettings(allowedRestDaysPerWeek: v);
            },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            initialValue: settings.streakRule.freezeEarnEveryNCompletions,
            decoration: const InputDecoration(
              labelText: 'Earn 1 freeze token every',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 0, child: Text('Disabled')),
              DropdownMenuItem(value: 5, child: Text('5 completions')),
              DropdownMenuItem(value: 7, child: Text('7 completions')),
              DropdownMenuItem(value: 14, child: Text('14 completions')),
            ],
            onChanged: (v) {
              if (v != null) {
                repo.updateSettings(freezeEarnEveryNCompletions: v);
              }
            },
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Auto-prompt freeze on missed streak (≥ 3 days)'),
            value: settings.streakRule.autoPromptFreeze,
            onChanged: (v) => repo.updateSettings(autoPromptFreeze: v),
          ),
          SwitchListTile(
            title: const Text('Partial credit scoring'),
            subtitle: const Text(
              'Numeric and timer habits count proportional progress in Daily Execution Score.',
            ),
            value: settings.partialCreditScoring,
            onChanged: (v) => repo.updateSettings(partialCreditScoring: v),
          ),
          SwitchListTile(
            title: const Text('Reduce motion'),
            value: settings.reduceMotion,
            onChanged: (v) => repo.updateSettings(reduceMotion: v),
          ),
          SwitchListTile(
            title: const Text('Haptic feedback'),
            value: settings.haptics,
            onChanged: (v) => repo.updateSettings(haptics: v),
          ),
          SwitchListTile(
            title: const Text('Points & badges (optional)'),
            value: settings.pointsAndBadgesEnabled,
            onChanged: (v) => repo.updateSettings(pointsAndBadgesEnabled: v),
          ),
        ],
      ),
    );
  }
}
