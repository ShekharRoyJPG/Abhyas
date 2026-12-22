import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';
import '../habit_detail/habit_detail_screen.dart';
import '../habit_editor/habit_editor_screen.dart';
import '../modules/mocks_and_errors_screen.dart';
import '../modules/study_doubts_screen.dart';
import '../settings/data_settings_screen.dart';
import '../templates/templates_gallery_screen.dart';

Future<void> showCommandPaletteDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _CommandPaletteDialog(),
  );
}

class _PaletteItem {
  const _PaletteItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onRun,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onRun;
}

class _CommandPaletteDialog extends ConsumerStatefulWidget {
  const _CommandPaletteDialog();

  @override
  ConsumerState<_CommandPaletteDialog> createState() =>
      _CommandPaletteDialogState();
}

class _CommandPaletteDialogState extends ConsumerState<_CommandPaletteDialog> {
  final _queryCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _queryCtrl.dispose();
    super.dispose();
  }

  static bool _fuzzyMatch(String haystack, String needle) {
    if (needle.isEmpty) return true;
    final h = haystack.toLowerCase();
    final n = needle.toLowerCase().trim();
    if (h.contains(n)) return true;
    var ni = 0;
    for (var hi = 0; hi < h.length && ni < n.length; hi++) {
      if (h[hi] == n[ni]) ni++;
    }
    return ni == n.length;
  }

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(activeHabitsProvider).asData?.value ?? const [];
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();

    final actions = <_PaletteItem>[
      _PaletteItem(
        title: 'New Habit',
        subtitle: 'Create a new habit (Ctrl+N)',
        icon: Icons.add_circle_outline,
        onRun: () {
          Navigator.of(context).pop();
          openHabitEditor(context);
        },
      ),
      _PaletteItem(
        title: 'Toggle Theme Mode',
        subtitle: 'Cycle Light / Dark / AMOLED',
        icon: Icons.brightness_6_outlined,
        onRun: () {
          final next = switch (settings.themeMode) {
            AppThemeMode.system => AppThemeMode.light,
            AppThemeMode.light => AppThemeMode.dark,
            AppThemeMode.dark => AppThemeMode.amoled,
            AppThemeMode.amoled => AppThemeMode.system,
          };
          ref.read(settingsRepositoryProvider).updateSettings(themeMode: next);
          Navigator.of(context).pop();
        },
      ),
      _PaletteItem(
        title: 'Go to Today',
        subtitle: 'Section (Ctrl+1)',
        icon: Icons.today,
        onRun: () {
          Navigator.of(context).pop();
          context.go('/today');
        },
      ),
      _PaletteItem(
        title: 'Go to Habits',
        subtitle: 'Section (Ctrl+2)',
        icon: Icons.check_circle_outline,
        onRun: () {
          Navigator.of(context).pop();
          context.go('/habits');
        },
      ),
      _PaletteItem(
        title: 'Go to Stats & Dashboard',
        subtitle: 'Section (Ctrl+3)',
        icon: Icons.bar_chart,
        onRun: () {
          Navigator.of(context).pop();
          context.go('/stats');
        },
      ),
      _PaletteItem(
        title: 'Go to Settings',
        subtitle: 'Section (Ctrl+4)',
        icon: Icons.settings,
        onRun: () {
          Navigator.of(context).pop();
          context.go('/settings');
        },
      ),
      _PaletteItem(
        title: 'Reminder Reliability Check',
        subtitle: 'Check permissions, battery & 5–10s test',
        icon: Icons.shield_outlined,
        onRun: () {
          Navigator.of(context).pop();
          context.push('/settings/reminders/reliability');
        },
      ),
      _PaletteItem(
        title: 'Study Doubts & Reminders',
        subtitle: 'Text/photo doubts with daily reminders',
        icon: Icons.help_center_outlined,
        onRun: () {
          Navigator.of(context).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const StudyDoubtsScreen()),
          );
        },
      ),
      _PaletteItem(
        title: 'Mocks & Priority Alerts',
        subtitle: 'Mock log, Silent/Alarm alerts & errors',
        icon: Icons.assignment_outlined,
        onRun: () {
          Navigator.of(context).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const MocksAndErrorsScreen(),
            ),
          );
        },
      ),
      _PaletteItem(
        title: 'Starter Packs & Templates',
        subtitle: 'SSC CGL 2027, Morning, Fitness & more',
        icon: Icons.auto_awesome_outlined,
        onRun: () {
          Navigator.of(context).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const TemplatesGalleryScreen(),
            ),
          );
        },
      ),
      _PaletteItem(
        title: 'Data, Backups & Export',
        subtitle: 'JSON/CSV export and restore',
        icon: Icons.import_export_outlined,
        onRun: () {
          Navigator.of(context).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const DataSettingsScreen(),
            ),
          );
        },
      ),
      for (final h in habits)
        _PaletteItem(
          title: h.name,
          subtitle: 'Open habit detail (${h.trackingMode.name})',
          icon: Icons.chevron_right,
          onRun: () {
            Navigator.of(context).pop();
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => HabitDetailScreen(habitId: h.id),
              ),
            );
          },
        ),
    ];

    final filtered = actions
        .where((a) => _fuzzyMatch('${a.title} ${a.subtitle}', _query))
        .toList();

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 460),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              TextField(
                controller: _queryCtrl,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Type a command or habit name...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => _query = v),
                onSubmitted: (_) {
                  if (filtered.isNotEmpty) filtered.first.onRun();
                },
              ),
              const SizedBox(height: 10),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(child: Text('No matching commands.'))
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final item = filtered[i];
                          return ListTile(
                            dense: true,
                            leading: Icon(item.icon),
                            title: Text(item.title),
                            subtitle: Text(item.subtitle),
                            onTap: item.onRun,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
