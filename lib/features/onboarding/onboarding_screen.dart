import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../data/db/database_provider.dart';
import '../../data/import_export/template_service.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/enums.dart';
import '../../domain/templates/starter_pack.dart';
import '../../shared/widgets/color_picker.dart';
import '../templates/templates_gallery_screen.dart';
import 'user_profile_provider.dart';

/// Skippable 3-step first-launch tutorial & setup (Sections 7, 17.7, 17.8).
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _step = 0;
  final _nameCtrl = TextEditingController();
  String? _selectedPackId = 'ssc_cgl_2027';
  AppThemeMode _themeMode = AppThemeMode.dark;
  Color _accent = HabitColorPicker.palette.first;
  int _rolloverHour = 4;

  @override
  void initState() {
    super.initState();
    _nameCtrl.text = ref.read(userProfileProvider).userName;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _skip() async {
    final profile = ref.read(userProfileProvider.notifier);
    if (_nameCtrl.text.trim().isNotEmpty) {
      await profile.setUserName(_nameCtrl.text);
    }
    await profile.markTutorialSeen();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _finish(List<StarterPack> packs) async {
    final profile = ref.read(userProfileProvider.notifier);
    await profile.setUserName(_nameCtrl.text);
    await profile.markTutorialSeen();

    final settingsRepo = ref.read(settingsRepositoryProvider);
    await settingsRepo.updateSettings(
      themeMode: _themeMode,
      accentColor: _accent.toARGB32(),
      dayRolloverHour: _rolloverHour,
    );

    if (_selectedPackId != null) {
      final pack = packs.where((p) => p.id == _selectedPackId).firstOrNull;
      if (pack != null) {
        await TemplateService(ref.read(appDatabaseProvider))
            .applyPack(pack, rolloverHour: _rolloverHour);
      }
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final packs = ref.watch(starterPacksProvider).asData?.value ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to ${AppConstants.appName}'),
        actions: [
          TextButton(
            onPressed: _skip,
            child: const Text('Skip'),
          ),
        ],
      ),
      body: Stepper(
        currentStep: _step,
        onStepContinue: () {
          if (_step < 2) {
            setState(() => _step += 1);
          } else {
            _finish(packs);
          }
        },
        onStepCancel: () {
          if (_step > 0) setState(() => _step -= 1);
        },
        steps: [
          Step(
            title: const Text('Your Name & Quick Guide'),
            isActive: _step >= 0,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'What should we call you?',
                    hintText: 'e.g. Shekhar',
                    prefixIcon: Icon(Icons.person_outline),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'How Abhyas works',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                const _TutorialTip(
                  icon: Icons.touch_app_outlined,
                  title: '1. Tap to log, swipe to skip',
                  subtitle:
                      'Tap a habit on Today to mark it done, add counts, or run a focus timer. Swipe left to skip without breaking your streak.',
                ),
                const _TutorialTip(
                  icon: Icons.local_fire_department_outlined,
                  title: '2. Streaks & freeze days',
                  subtitle:
                      'Earn freeze tokens automatically as you stay consistent, or set weekly rest days in Settings.',
                ),
                const _TutorialTip(
                  icon: Icons.bar_chart_outlined,
                  title: '3. Stats, study & workouts',
                  subtitle:
                      'Track heatmaps, mock scores, syllabus chapters, and gym lifts all in one place.',
                ),
                const _TutorialTip(
                  icon: Icons.lock_outline,
                  title: '4. 100% offline & private',
                  subtitle:
                      'Your data stays on your device. Export anytime in JSON, CSV, or Excel, or connect your own Firebase.',
                ),
              ],
            ),
          ),
          Step(
            title: const Text('Choose a Starter Pack'),
            isActive: _step >= 1,
            content: RadioGroup<String?>(
              groupValue: _selectedPackId,
              onChanged: (v) => setState(() => _selectedPackId = v),
              child: Column(
                children: [
                  const RadioListTile<String?>(
                    value: null,
                    title: Text('Start blank'),
                    subtitle: Text('Create your own habits from scratch'),
                  ),
                  for (final p in packs)
                    RadioListTile<String?>(
                      value: p.id,
                      title: Text(p.name),
                      subtitle: Text(p.description),
                    ),
                ],
              ),
            ),
          ),
          Step(
            title: const Text('Theme & Logical Day'),
            isActive: _step >= 2,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedButton<AppThemeMode>(
                  segments: const [
                    ButtonSegment(value: AppThemeMode.system, label: Text('System')),
                    ButtonSegment(value: AppThemeMode.light, label: Text('Light')),
                    ButtonSegment(value: AppThemeMode.dark, label: Text('AMOLED')),
                    ButtonSegment(value: AppThemeMode.amoled, label: Text('Black')),
                  ],
                  selected: {_themeMode},
                  onSelectionChanged: (s) =>
                      setState(() => _themeMode = s.first),
                ),
                const SizedBox(height: 12),
                HabitColorPicker(
                  selectedColor: _accent,
                  onChanged: (c) => setState(() => _accent = c),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: _rolloverHour,
                  decoration: const InputDecoration(
                    labelText: 'Day rollover hour (night-owl setting)',
                    helperText:
                        'Sessions before this hour count toward yesterday.',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (var h = 0; h <= 6; h++)
                      DropdownMenuItem(value: h, child: Text('0$h:00')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _rolloverHour = v);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TutorialTip extends StatelessWidget {
  const _TutorialTip({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.bodyMedium),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
