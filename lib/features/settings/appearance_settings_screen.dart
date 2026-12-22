import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';
import '../../shared/theme/app_theme.dart';
import '../../shared/widgets/color_picker.dart';

class AppearanceSettingsScreen extends ConsumerWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final repo = ref.read(settingsRepositoryProvider);

    final bgOverride = settings.backgroundColorOverride != null
        ? Color(settings.backgroundColorOverride!)
        : null;
    final hasContrastWarning = bgOverride != null &&
        AppTheme.failsWcagAa(
          bgOverride,
          Theme.of(context).colorScheme.onSurface,
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Appearance')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Live preview card (Section 8)
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(settings.accentColor),
                child: const Icon(Icons.check, color: Colors.white),
              ),
              title: const Text('Live Card Preview'),
              subtitle: Text(
                '${settings.cardStyle.name} · radius ${settings.cornerRadius.round()} · ${settings.fontFamilyKey}',
              ),
            ),
          ),
          if (hasContrastWarning)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: ListTile(
                  leading: Icon(
                    Icons.warning_amber_rounded,
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                  title: Text(
                    'Low contrast background detected; text color was auto-adjusted.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text('Theme Mode', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<AppThemeMode>(
            segments: const [
              ButtonSegment(value: AppThemeMode.system, label: Text('System')),
              ButtonSegment(value: AppThemeMode.light, label: Text('Light')),
              ButtonSegment(value: AppThemeMode.dark, label: Text('Dark')),
              ButtonSegment(value: AppThemeMode.amoled, label: Text('AMOLED')),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (s) =>
                repo.updateSettings(themeMode: s.first),
          ),
          const SizedBox(height: 16),
          Text('Accent Color', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          HabitColorPicker(
            selectedColor: Color(settings.accentColor),
            onChanged: (c) => repo.updateSettings(accentColor: c.toARGB32()),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: settings.fontFamilyKey,
            decoration: const InputDecoration(
              labelText: 'Font Family',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final e in AppTheme.fontLabels.entries)
                DropdownMenuItem(value: e.key, child: Text(e.value)),
            ],
            onChanged: (v) {
              if (v != null) repo.updateSettings(fontFamilyKey: v);
            },
          ),
          const SizedBox(height: 16),
          Text(
            'Text Scale (${settings.textScale.toStringAsFixed(2)}×)',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Slider(
            value: settings.textScale.clamp(0.8, 1.4),
            min: 0.8,
            max: 1.4,
            divisions: 12,
            label: '${settings.textScale.toStringAsFixed(2)}×',
            onChanged: (v) => repo.updateSettings(textScale: v),
          ),
          const SizedBox(height: 8),
          Text('Card Style', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<CardStyle>(
            segments: const [
              ButtonSegment(value: CardStyle.compact, label: Text('Compact')),
              ButtonSegment(value: CardStyle.expanded, label: Text('Expanded')),
            ],
            selected: {settings.cardStyle},
            onSelectionChanged: (s) => repo.updateSettings(cardStyle: s.first),
          ),
          const SizedBox(height: 16),
          Text(
            'Card Corner Radius (${settings.cornerRadius.round()} dp)',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Slider(
            value: settings.cornerRadius.clamp(0, 28),
            min: 0,
            max: 28,
            divisions: 14,
            label: '${settings.cornerRadius.round()}',
            onChanged: (v) => repo.updateSettings(cornerRadius: v),
          ),
          const SizedBox(height: 8),
          Text('Default View Mode', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<ViewMode>(
            segments: const [
              ButtonSegment(value: ViewMode.list, label: Text('List')),
              ButtonSegment(value: ViewMode.grid, label: Text('Grid')),
            ],
            selected: {settings.defaultViewMode},
            onSelectionChanged: (s) =>
                repo.updateSettings(defaultViewMode: s.first),
          ),
          const SizedBox(height: 16),
          if (settings.backgroundColorOverride != null)
            OutlinedButton(
              onPressed: () =>
                  repo.updateSettings(clearBackgroundColorOverride: true),
              child: const Text('Reset Custom Background'),
            ),
        ],
      ),
    );
  }
}
