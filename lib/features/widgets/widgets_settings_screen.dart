import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/widget_snapshot_builder.dart';
import '../../platform/platform_info.dart';
import 'widget_snapshot_service.dart';

class WidgetsSettingsScreen extends ConsumerStatefulWidget {
  const WidgetsSettingsScreen({super.key});

  @override
  ConsumerState<WidgetsSettingsScreen> createState() =>
      _WidgetsSettingsScreenState();
}

class _WidgetsSettingsScreenState extends ConsumerState<WidgetsSettingsScreen> {
  WidgetConfig _config = const WidgetConfig();
  bool _loaded = false;

  static const _widgetCatalog = [
    ('1. Today ring (2×2)', 'Progress ring, best streak & date'),
    ('2. Today list (4×3)', 'Next incomplete habits with tap-to-complete / +1'),
    ('3. Streak week (4×2)', 'Streak count + 7 day dots'),
    ('4. Heatmap (4×2)', '14-week heatmap + completion %'),
    ('5. Weekly bars (4×2)', '7-day completion bars + %'),
    ('6. One-tap habit (1×1)', 'Single habit toggle & undo'),
    ('7. Quick add (1×1)', 'Open New habit or quick preset'),
    ('8. Timer (2×1)', 'Start/pause countdown for a timer habit'),
    ('9. Next reminder (2×1)', 'Next scheduled reminder & style'),
    ('10. Goal countdown (2×2)', 'Days left until your goal/exam date'),
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final cfg = await ref.read(widgetSnapshotServiceProvider).loadConfig();
    if (mounted) {
      setState(() {
        _config = cfg;
        _loaded = true;
      });
    }
  }

  Future<void> _save(WidgetConfig next) async {
    setState(() => _config = next);
    await ref.read(widgetSnapshotServiceProvider).saveConfig(next);
  }

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(activeHabitsProvider).asData?.value ?? const [];
    final timerHabits = habits
        .where((h) => h.trackingMode.name == 'timer' || h.trackingMode.name == 'pomodoro')
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Home-Screen Widgets (10)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (PlatformInfo.isWindows)
            const Card(
              child: ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Android Home-Screen Widgets'),
                subtitle: Text(
                  'Windows uses the system-tray menu for quick-logging. Configure your Android widgets below when running on Android.',
                ),
              ),
            ),
          if (_loaded) ...[
            SwitchListTile(
              title: const Text('Transparent widget background'),
              value: _config.transparentBackground,
              onChanged: (v) => _save(
                WidgetConfig(
                  streakWeekHabitId: _config.streakWeekHabitId,
                  heatmapHabitId: _config.heatmapHabitId,
                  oneTapHabitId: _config.oneTapHabitId,
                  timerHabitId: _config.timerHabitId,
                  goalTitle: _config.goalTitle,
                  goalDateKey: _config.goalDateKey,
                  transparentBackground: v,
                ),
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              initialValue: _config.streakWeekHabitId,
              decoration: const InputDecoration(
                labelText: 'Widget 3 (Streak week) habit',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('All habits')),
                for (final h in habits)
                  DropdownMenuItem(value: h.id, child: Text(h.name)),
              ],
              onChanged: (v) => _save(
                WidgetConfig(
                  streakWeekHabitId: v,
                  heatmapHabitId: _config.heatmapHabitId,
                  oneTapHabitId: _config.oneTapHabitId,
                  timerHabitId: _config.timerHabitId,
                  goalTitle: _config.goalTitle,
                  goalDateKey: _config.goalDateKey,
                  transparentBackground: _config.transparentBackground,
                ),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: _config.heatmapHabitId,
              decoration: const InputDecoration(
                labelText: 'Widget 4 (Heatmap) habit',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('First active')),
                for (final h in habits)
                  DropdownMenuItem(value: h.id, child: Text(h.name)),
              ],
              onChanged: (v) => _save(
                WidgetConfig(
                  streakWeekHabitId: _config.streakWeekHabitId,
                  heatmapHabitId: v,
                  oneTapHabitId: _config.oneTapHabitId,
                  timerHabitId: _config.timerHabitId,
                  goalTitle: _config.goalTitle,
                  goalDateKey: _config.goalDateKey,
                  transparentBackground: _config.transparentBackground,
                ),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: _config.oneTapHabitId,
              decoration: const InputDecoration(
                labelText: 'Widget 6 (One-tap 1×1) habit',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('First active')),
                for (final h in habits)
                  DropdownMenuItem(value: h.id, child: Text(h.name)),
              ],
              onChanged: (v) => _save(
                WidgetConfig(
                  streakWeekHabitId: _config.streakWeekHabitId,
                  heatmapHabitId: _config.heatmapHabitId,
                  oneTapHabitId: v,
                  timerHabitId: _config.timerHabitId,
                  goalTitle: _config.goalTitle,
                  goalDateKey: _config.goalDateKey,
                  transparentBackground: _config.transparentBackground,
                ),
              ),
            ),
            if (timerHabits.isNotEmpty) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String?>(
                initialValue: _config.timerHabitId,
                decoration: const InputDecoration(
                  labelText: 'Widget 8 (Timer 2×1) habit',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem(value: null, child: Text('First timer')),
                  for (final h in timerHabits)
                    DropdownMenuItem(value: h.id, child: Text(h.name)),
                ],
                onChanged: (v) => _save(
                  WidgetConfig(
                    streakWeekHabitId: _config.streakWeekHabitId,
                    heatmapHabitId: _config.heatmapHabitId,
                    oneTapHabitId: _config.oneTapHabitId,
                    timerHabitId: v,
                    goalTitle: _config.goalTitle,
                    goalDateKey: _config.goalDateKey,
                    transparentBackground: _config.transparentBackground,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () async {
                await ref
                    .read(widgetSnapshotServiceProvider)
                    .refreshAllWidgets();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Refreshed all 10 widgets.')),
                  );
                }
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh All Widgets'),
            ),
          ],
          const Divider(height: 28),
          Text(
            'Available Android Widgets',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final w in _widgetCatalog)
            Card(
              child: ListTile(
                dense: true,
                leading: const Icon(Icons.widgets_outlined),
                title: Text(w.$1),
                subtitle: Text(w.$2),
              ),
            ),
        ],
      ),
    );
  }
}
