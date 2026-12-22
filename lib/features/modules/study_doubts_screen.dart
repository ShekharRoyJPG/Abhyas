import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../data/db/database_provider.dart';
import '../../data/notifications/notification_service.dart';
import '../../data/repositories/repositories_provider.dart';

/// Separate section to manage study doubts with text/photo, daily reminder,
/// and a solved checkbox (repeats daily until marked solved).
class StudyDoubtsScreen extends ConsumerWidget {
  const StudyDoubtsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doubts = ref.watch(studyDoubtsProvider).asData?.value ?? const [];

    return Scaffold(
      appBar: AppBar(title: const Text('Study Doubts & Reminders')),
      body: doubts.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No study doubts saved yet. Tap + to add a text or photo doubt with a daily reminder.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: doubts.length,
              itemBuilder: (ctx, i) {
                final d = doubts[i];
                final hh = (d.reminderMinutes ~/ 60).toString().padLeft(2, '0');
                final mm = (d.reminderMinutes % 60).toString().padLeft(2, '0');
                final hasImage =
                    d.imagePath != null && File(d.imagePath!).existsSync();

                return Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        value: d.isSolved,
                        title: Text(
                          d.title,
                          style: TextStyle(
                            decoration: d.isSolved
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        subtitle: Text(
                          [
                            if (d.details != null && d.details!.isNotEmpty)
                              d.details!,
                            d.isSolved
                                ? 'Solved · Reminders stopped'
                                : 'Daily reminder at $hh:$mm until solved',
                          ].join(' · '),
                        ),
                        secondary: IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            await ref
                                .read(doubtAndMockAlertRepositoryProvider)
                                .deleteDoubt(d.id);
                            await ref
                                .read(notificationServiceProvider)
                                .rebuildFromDatabase(
                                  ref.read(appDatabaseProvider),
                                );
                          },
                        ),
                        onChanged: (val) async {
                          await ref
                              .read(doubtAndMockAlertRepositoryProvider)
                              .setDoubtSolved(d.id, val ?? false);
                          await ref
                              .read(notificationServiceProvider)
                              .rebuildFromDatabase(
                                ref.read(appDatabaseProvider),
                              );
                        },
                      ),
                      if (hasImage)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: InkWell(
                            onTap: () => showDialog<void>(
                              context: context,
                              builder: (_) => Dialog(
                                child: InteractiveViewer(
                                  child: Image.file(File(d.imagePath!)),
                                ),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                File(d.imagePath!),
                                height: 140,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showAddDoubtDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add Doubt'),
      ),
    );
  }

  static Future<void> showAddDoubtDialog(
    BuildContext context,
    WidgetRef ref, {
    String initialTitle = '',
  }) async {
    final titleCtrl = TextEditingController(text: initialTitle);
    final detailsCtrl = TextEditingController();
    TimeOfDay time = const TimeOfDay(hour: 20, minute: 0);
    String? savedImagePath;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('New Study Doubt'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Doubt / Question',
                    hintText: 'e.g. Trigonometry identity Q.14',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: detailsCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.alarm),
                  title: Text(
                    'Daily reminder: ${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
                  ),
                  subtitle: const Text('Repeats daily until marked solved'),
                  trailing: TextButton(
                    onPressed: () async {
                      final picked = await showTimePicker(
                        context: ctx,
                        initialTime: time,
                      );
                      if (picked != null) setState(() => time = picked);
                    },
                    child: const Text('Change'),
                  ),
                ),
                const SizedBox(height: 6),
                OutlinedButton.icon(
                  onPressed: () async {
                    final files = await FilePicker.pickFiles(
                      type: FileType.image,
                    );
                    if (files.isEmpty || files.single.path == null) return;
                    final src = File(files.single.path!);
                    final dir = await getApplicationSupportDirectory();
                    final imgDir = Directory(p.join(dir.path, 'doubt_images'));
                    if (!imgDir.existsSync()) imgDir.createSync(recursive: true);
                    final dest = p.join(
                      imgDir.path,
                      '${const Uuid().v4()}${p.extension(src.path)}',
                    );
                    await src.copy(dest);
                    setState(() => savedImagePath = dest);
                  },
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(
                    savedImagePath == null
                        ? 'Attach photo / screenshot'
                        : 'Photo attached (tap to replace)',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (titleCtrl.text.trim().isEmpty) return;
                await ref
                    .read(notificationServiceProvider)
                    .requestPermissionIfNeeded();
                await ref.read(doubtAndMockAlertRepositoryProvider).upsertDoubt(
                      title: titleCtrl.text.trim(),
                      details: detailsCtrl.text.trim().isEmpty
                          ? null
                          : detailsCtrl.text.trim(),
                      imagePath: savedImagePath,
                      reminderMinutes: time.hour * 60 + time.minute,
                    );
                await ref
                    .read(notificationServiceProvider)
                    .rebuildFromDatabase(ref.read(appDatabaseProvider));
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    titleCtrl.dispose();
    detailsCtrl.dispose();
  }
}
