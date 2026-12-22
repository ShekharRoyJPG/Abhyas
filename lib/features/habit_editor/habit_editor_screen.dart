import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/date_keys.dart';
import '../../data/db/database_provider.dart';
import '../../data/notifications/notification_service.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';
import '../../domain/models/schedule_version.dart';
import '../../domain/models/streak_rule.dart';
import '../../shared/widgets/color_picker.dart';
import '../../shared/widgets/habit_icons.dart';
import '../../shared/widgets/icon_picker.dart';

/// Opens the Habit Editor as a dialog on desktop/wide screens or a full page
/// on compact screens (Section 7).
Future<void> openHabitEditor(BuildContext context, {Habit? existing}) {
  final width = MediaQuery.sizeOf(context).width;
  if (width >= AppConstants.compactBreakpoint) {
    return showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620, maxHeight: 780),
          child: HabitEditorView(existing: existing, isDialog: true),
        ),
      ),
    );
  }
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => HabitEditorView(existing: existing, isDialog: false),
    ),
  );
}

class HabitEditorView extends ConsumerStatefulWidget {
  const HabitEditorView({
    super.key,
    this.existing,
    required this.isDialog,
  });

  final Habit? existing;
  final bool isDialog;

  @override
  ConsumerState<HabitEditorView> createState() => _HabitEditorViewState();
}

class _HabitEditorViewState extends ConsumerState<HabitEditorView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _targetCtrl;
  late final TextEditingController _unitCtrl;
  late final TextEditingController _cueCtrl;
  late final TextEditingController _minVersionCtrl;
  late final TextEditingController _checklistCtrl;
  late final TextEditingController _choicesCtrl;

  late String _iconKey;
  late Color _color;
  String? _categoryId;
  late TrackingMode _mode;
  late GoalDirection _direction;
  late ScheduleKind _scheduleKind;
  late Set<int> _weekdays;
  late int _timesPerWeek;
  late int _timesPerMonth;
  late int _everyNDays;
  late List<String> _specificDates;
  late List<ReminderConfig> _reminders;
  late String _startDate;
  late bool _allowDoubts;
  bool _dirty = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _targetCtrl = TextEditingController(
      text: e != null ? e.targetValue.toString() : '1',
    );
    _unitCtrl = TextEditingController(text: e?.unit ?? '');
    _cueCtrl = TextEditingController(text: e?.cue ?? '');
    _minVersionCtrl = TextEditingController(
      text: e?.minimumVersion?.targetValue.toString() ?? '',
    );
    _checklistCtrl = TextEditingController(
      text: e?.checklistItems.map((i) => i.label).join(', ') ?? '',
    );
    _choicesCtrl = TextEditingController(
      text: e?.choiceOptions.map((c) => c.label).join(', ') ?? '',
    );

    _iconKey = e?.iconKey ?? 'check';
    _color = e != null ? Color(e.colorValue) : HabitColorPicker.palette.first;
    _categoryId = e?.categoryId;
    _mode = e?.trackingMode ?? TrackingMode.checkbox;
    _direction = e?.goalDirection ?? GoalDirection.atLeast;

    final activeSched = e?.scheduleVersions.lastOrNull;
    _scheduleKind = activeSched?.kind ?? ScheduleKind.daily;
    _weekdays = {
      for (var d = DateTime.monday; d <= DateTime.sunday; d++)
        if (activeSched?.includesWeekday(d) ?? true) d,
    };
    _timesPerWeek = activeSched?.timesPerWeek ?? 3;
    _timesPerMonth = activeSched?.timesPerMonth ?? 24;
    _everyNDays = activeSched?.everyNDays ?? 2;
    _specificDates = List<String>.from(activeSched?.specificDates ?? const []);
    _reminders = List<ReminderConfig>.from(e?.reminders ?? const []);
    final rollover =
        ref.read(appSettingsProvider).asData?.value.dayRolloverHour ?? 4;
    _startDate =
        e?.startDate ?? DateKeys.todayKey(DateTime.now(), rollover);
    _allowDoubts = e?.allowsDoubts ?? false;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _targetCtrl.dispose();
    _unitCtrl.dispose();
    _cueCtrl.dispose();
    _minVersionCtrl.dispose();
    _checklistCtrl.dispose();
    _choicesCtrl.dispose();
    super.dispose();
  }

  Future<bool> _confirmDiscard() async {
    if (!_dirty) return true;
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('You have unsaved changes in this habit.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep editing'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
    return res ?? false;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final today = DateKeys.format(DateTime.now());
    final existing = widget.existing;
    final id = existing?.id ?? const Uuid().v4();
    final target = double.tryParse(_targetCtrl.text.trim()) ?? 1.0;

    final newVersion = ScheduleVersion(
      effectiveFrom: existing == null ? _startDate : today,
      kind: _scheduleKind,
      weekdaysMask: ScheduleVersion.maskFromWeekdays(_weekdays),
      timesPerWeek: _timesPerWeek,
      timesPerMonth: _timesPerMonth,
      everyNDays: _everyNDays,
      specificDates: _specificDates,
    );

    final versions = existing == null
        ? [newVersion]
        : [
            ...existing.scheduleVersions
                .where((v) => v.effectiveFrom != newVersion.effectiveFrom),
            newVersion,
          ];

    final minTarget = double.tryParse(_minVersionCtrl.text.trim());
    final checklist = _mode == TrackingMode.checklist
        ? _checklistCtrl.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList()
            .asMap()
            .entries
            .map((e) => ChecklistItemDef(id: 'item_${e.key}', label: e.value))
            .toList()
        : const <ChecklistItemDef>[];
    final choices = _mode == TrackingMode.choice
        ? _choicesCtrl.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .map((s) => ChoiceOptionDef(key: s.toLowerCase(), label: s))
            .toList()
        : const <ChoiceOptionDef>[];

    final updatedTags = <String>[
      for (final t in existing?.tags ?? const <String>[])
        if (t != 'doubts') t,
      if (_allowDoubts) 'doubts',
    ];

    final habit = Habit(
      id: id,
      name: _nameCtrl.text.trim(),
      iconKey: _iconKey,
      colorValue: _color.toARGB32(),
      categoryId: _categoryId,
      tags: updatedTags,
      trackingMode: _mode,
      goalDirection: _mode == TrackingMode.limit
          ? GoalDirection.atMost
          : _direction,
      targetValue: target <= 0 ? 1.0 : target,
      unit: _unitCtrl.text.trim().isEmpty ? null : _unitCtrl.text.trim(),
      scheduleVersions: versions,
      startDate: _startDate,
      endDate: existing?.endDate,
      pausedFrom: existing?.pausedFrom,
      pausedUntil: existing?.pausedUntil,
      isArchived: existing?.isArchived ?? false,
      reminders: _reminders,
      streakRuleOverride: existing?.streakRuleOverride,
      sortOrder: existing?.sortOrder ??
          DateTime.now().millisecondsSinceEpoch.toDouble(),
      checklistItems: checklist,
      choiceOptions: choices,
      minimumVersion: minTarget != null && minTarget > 0
          ? MinimumVersion(targetValue: minTarget)
          : null,
      cue: _cueCtrl.text.trim().isEmpty ? null : _cueCtrl.text.trim(),
    );

    await ref.read(habitRepositoryProvider).upsertHabit(habit);
    if (_reminders.isNotEmpty || (existing?.reminders.isNotEmpty ?? false)) {
      try {
        await ref
            .read(notificationServiceProvider)
            .rebuildFromDatabase(ref.read(appDatabaseProvider));
      } catch (_) {}
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider).asData?.value ?? const [];

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final ok = await _confirmDiscard();
        if (ok && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.existing == null ? 'New Habit' : 'Edit Habit'),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () async {
              if (await _confirmDiscard() && context.mounted) {
                Navigator.of(context).pop();
              }
            },
          ),
          actions: [
            FilledButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
            const SizedBox(width: 12),
          ],
        ),
        body: Form(
          key: _formKey,
          onChanged: () => _dirty = true,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Live preview card (Section 7)
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _color.withValues(alpha: 0.16),
                    child: HabitIconBadge(iconKey: _iconKey, color: _color),
                  ),
                  title: Text(
                    _nameCtrl.text.trim().isEmpty
                        ? 'Habit Preview'
                        : _nameCtrl.text.trim(),
                  ),
                  subtitle: Text(
                    '${_mode.name} • Target ${_targetCtrl.text} ${_unitCtrl.text}'.trim(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Habit name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Name is required' : null,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<TrackingMode>(
                isExpanded: true,
                initialValue: _mode,
                decoration: const InputDecoration(
                  labelText: 'How do you track it?',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final m in TrackingMode.values)
                    DropdownMenuItem(
                      value: m,
                      child: Text(
                        _trackingModeLabel(m),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    _mode = v;
                    _dirty = true;
                  });
                },
              ),
              if (_mode != TrackingMode.checkbox) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _targetCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: _targetLabel(_mode),
                          hintText: _targetHint(_mode),
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _unitCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Unit (optional)',
                          hintText: 'e.g. glasses, min, pages',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
              ],
              if (_mode == TrackingMode.checklist) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _checklistCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Checklist items (comma-separated)',
                    hintText: 'Task 1, Task 2, Task 3',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              if (_mode == TrackingMode.choice) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _choicesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Choice options (comma-separated)',
                    hintText: 'Push, Pull, Legs',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              DropdownButtonFormField<String?>(
                initialValue: _categoryId,
                decoration: const InputDecoration(
                  labelText: 'Pillar / Category',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('None'),
                  ),
                  for (final c in categories)
                    DropdownMenuItem<String?>(value: c.id, child: Text(c.name)),
                ],
                onChanged: (v) => setState(() {
                  _categoryId = v;
                  _dirty = true;
                }),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<ScheduleKind>(
                isExpanded: true,
                initialValue: _scheduleKind,
                decoration: const InputDecoration(
                  labelText: 'How often?',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final k in ScheduleKind.values)
                    DropdownMenuItem(
                      value: k,
                      child: Text(
                        _scheduleKindLabel(k),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    _scheduleKind = v;
                    _dirty = true;
                  });
                },
              ),
              if (_scheduleKind == ScheduleKind.weekdays) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  children: [
                    for (var d = DateTime.monday; d <= DateTime.sunday; d++)
                      FilterChip(
                        label: Text(const ['M', 'T', 'W', 'T', 'F', 'S', 'S'][d - 1]),
                        selected: _weekdays.contains(d),
                        onSelected: (sel) => setState(() {
                          if (sel) {
                            _weekdays.add(d);
                          } else if (_weekdays.length > 1) {
                            _weekdays.remove(d);
                          }
                          _dirty = true;
                        }),
                      ),
                  ],
                ),
              ],
              if (_scheduleKind == ScheduleKind.specificDates) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final dk in _specificDates)
                      InputChip(
                        label: Text(dk),
                        onDeleted: () => setState(() {
                          _specificDates.remove(dk);
                          _dirty = true;
                        }),
                      ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 18),
                      label: const Text('Add date'),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2024),
                          lastDate: DateTime(2032),
                        );
                        if (picked != null) {
                          final dk = DateKeys.format(picked);
                          if (!_specificDates.contains(dk)) {
                            setState(() {
                              _specificDates.add(dk);
                              _specificDates.sort();
                              _dirty = true;
                            });
                          }
                        }
                      },
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enable Study Doubts for this habit'),
                subtitle: const Text(
                  'Adds a quick Doubt button on this habit to save questions & photos',
                ),
                value: _allowDoubts,
                onChanged: (v) => setState(() {
                  _allowDoubts = v;
                  _dirty = true;
                }),
              ),
              const SizedBox(height: 8),
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: const Text('More options (fallback goal & cue)'),
                subtitle: const Text(
                  'Optional routine trigger and smaller busy-day goal',
                ),
                children: [
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _cueCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Routine trigger (optional)',
                      hintText: 'e.g. After morning tea, read 10 pages',
                      helperText: 'A short reminder of when or where you do this.',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _minVersionCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Easy fallback goal (optional)',
                      hintText: 'e.g. 10 instead of 50 on busy days',
                      helperText:
                          'Doing at least this smaller amount still keeps your streak.',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
              const SizedBox(height: 16),
              Text('Color', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              HabitColorPicker(
                selectedColor: _color,
                onChanged: (c) => setState(() {
                  _color = c;
                  _dirty = true;
                }),
              ),
              const SizedBox(height: 16),
              Text('Icon', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              HabitIconPicker(
                selectedKey: _iconKey,
                accentColor: _color,
                onChanged: (k) => setState(() {
                  _iconKey = k;
                  _dirty = true;
                }),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Reminders',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: const TimeOfDay(hour: 9, minute: 0),
                      );
                      if (picked == null) return;
                      if (_reminders.isEmpty) {
                        await ref
                            .read(notificationServiceProvider)
                            .requestPermissionIfNeeded();
                      }
                      setState(() {
                        _reminders.add(
                          ReminderConfig(
                            id: const Uuid().v4(),
                            minutesSinceMidnight:
                                picked.hour * 60 + picked.minute,
                          ),
                        );
                        _dirty = true;
                      });
                    },
                    icon: const Icon(Icons.add_alarm, size: 18),
                    label: const Text('Add reminder'),
                  ),
                ],
              ),
              if (_reminders.isEmpty)
                Text(
                  'No reminders set for this habit.',
                  style: Theme.of(context).textTheme.bodySmall,
                )
              else
                for (var idx = 0; idx < _reminders.length; idx++)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            dense: true,
                            leading: const Icon(Icons.alarm_outlined),
                            title: Text(
                              '${(_reminders[idx].minutesSinceMidnight ~/ 60).toString().padLeft(2, '0')}:${(_reminders[idx].minutesSinceMidnight % 60).toString().padLeft(2, '0')}',
                            ),
                            subtitle: Text(
                              _reminders[idx].daysMask == null ||
                                      _reminders[idx].daysMask == 127
                                  ? 'Every Day'
                                  : 'Specific Days',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                DropdownButton<ReminderStyle>(
                                  value: _reminders[idx].style,
                                  underline: const SizedBox.shrink(),
                                  items: [
                                    for (final s in ReminderStyle.values)
                                      DropdownMenuItem(
                                        value: s,
                                        child: Text(s.name),
                                      ),
                                  ],
                                  onChanged: (s) async {
                                    if (s == null) return;
                                    if (s == ReminderStyle.alarm) {
                                      await ref
                                          .read(notificationServiceProvider)
                                          .requestExactAlarmsIfNeeded();
                                    }
                                    final r = _reminders[idx];
                                    setState(() {
                                      _reminders[idx] = ReminderConfig(
                                        id: r.id,
                                        minutesSinceMidnight:
                                            r.minutesSinceMidnight,
                                        daysMask: r.daysMask,
                                        smart: s == ReminderStyle.nudge || r.smart,
                                        enabled: r.enabled,
                                        style: s,
                                      );
                                      _dirty = true;
                                    });
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    size: 20,
                                  ),
                                  onPressed: () => setState(() {
                                    _reminders.removeAt(idx);
                                    _dirty = true;
                                  }),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                ChoiceChip(
                                  label: const Text('Every Day'),
                                  selected: _reminders[idx].daysMask == null ||
                                      _reminders[idx].daysMask == 127,
                                  onSelected: (_) {
                                    final r = _reminders[idx];
                                    setState(() {
                                      _reminders[idx] = ReminderConfig(
                                        id: r.id,
                                        minutesSinceMidnight:
                                            r.minutesSinceMidnight,
                                        daysMask: 127,
                                        smart: r.smart,
                                        enabled: r.enabled,
                                        style: r.style,
                                      );
                                      _dirty = true;
                                    });
                                  },
                                ),
                                ChoiceChip(
                                  label: const Text('Specific Days'),
                                  selected: _reminders[idx].daysMask != null &&
                                      _reminders[idx].daysMask != 127,
                                  onSelected: (_) {
                                    final r = _reminders[idx];
                                    setState(() {
                                      _reminders[idx] = ReminderConfig(
                                        id: r.id,
                                        minutesSinceMidnight:
                                            r.minutesSinceMidnight,
                                        daysMask: r.daysMask == null ||
                                                r.daysMask == 127
                                            ? 31 // Mon-Fri default
                                            : r.daysMask,
                                        smart: r.smart,
                                        enabled: r.enabled,
                                        style: r.style,
                                      );
                                      _dirty = true;
                                    });
                                  },
                                ),
                                if (_reminders[idx].daysMask != null &&
                                    _reminders[idx].daysMask != 127)
                                  for (var d = DateTime.monday;
                                      d <= DateTime.sunday;
                                      d++)
                                    FilterChip(
                                      label: Text(
                                        const ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                                            [d - 1],
                                      ),
                                      selected: (_reminders[idx].daysMask! &
                                              (1 << (d - 1))) !=
                                          0,
                                      onSelected: (sel) {
                                        final r = _reminders[idx];
                                        var mask = r.daysMask ?? 31;
                                        final bit = 1 << (d - 1);
                                        mask = sel ? (mask | bit) : (mask & ~bit);
                                        if (mask == 0) mask = bit;
                                        setState(() {
                                          _reminders[idx] = ReminderConfig(
                                            id: r.id,
                                            minutesSinceMidnight:
                                                r.minutesSinceMidnight,
                                            daysMask: mask,
                                            smart: r.smart,
                                            enabled: r.enabled,
                                            style: r.style,
                                          );
                                          _dirty = true;
                                        });
                                      },
                                    ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  static String _trackingModeLabel(TrackingMode mode) => switch (mode) {
        TrackingMode.checkbox => 'Yes / No (Simple check-off)',
        TrackingMode.count => 'Count (e.g. 8 glasses, 50 questions)',
        TrackingMode.limit => 'Limit (stay under a max amount)',
        TrackingMode.timer => 'Timer (focus countdown)',
        TrackingMode.timeRange => 'Time block (start & end time)',
        TrackingMode.pomodoro => 'Pomodoro (25/5 focus cycles)',
        TrackingMode.measurement => 'Measurement (weight, sleep, protein)',
        TrackingMode.rating => 'Rating (1–5 stars)',
        TrackingMode.checklist => 'Checklist (sub-tasks)',
        TrackingMode.choice => 'Choice (pick an option)',
        TrackingMode.text => 'Note / Journal entry',
        TrackingMode.quit => 'Quit / Avoid (days clean)',
        TrackingMode.linked => 'Linked total (auto-summed)',
      };

  static String _scheduleKindLabel(ScheduleKind kind) => switch (kind) {
        ScheduleKind.daily => 'Every day',
        ScheduleKind.weekdays => 'Specific weekdays',
        ScheduleKind.timesPerWeek => 'X times per week',
        ScheduleKind.timesPerMonth => 'X times per month',
        ScheduleKind.everyNDays => 'Every N days',
        ScheduleKind.specificDates => 'Specific calendar dates',
      };

  static String _targetLabel(TrackingMode mode) => switch (mode) {
        TrackingMode.timer => 'Target seconds (e.g. 1500 = 25m)',
        TrackingMode.limit => 'Max allowed',
        TrackingMode.rating => 'Minimum stars (1–5)',
        _ => 'Daily goal',
      };

  static String _targetHint(TrackingMode mode) => switch (mode) {
        TrackingMode.timer => '1500',
        TrackingMode.limit => '30',
        TrackingMode.rating => '4',
        _ => '8',
      };
}
