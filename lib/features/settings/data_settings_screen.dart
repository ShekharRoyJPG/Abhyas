import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/db/database_provider.dart';
import '../../data/import_export/csv_codec.dart';
import '../../data/import_export/data_backup_service.dart';
import '../../data/import_export/json_backup.dart';
import '../../data/import_export/workbook_codec.dart';
import '../../data/import_export/workbook_service.dart';
import '../../data/notifications/notification_service.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../platform/platform_info.dart';

final dataBackupServiceProvider = Provider<DataBackupService>((ref) {
  return DataBackupService(ref.watch(appDatabaseProvider));
});

final workbookServiceProvider = Provider<WorkbookService>((ref) {
  return WorkbookService(
    ref.watch(appDatabaseProvider),
    ref.watch(dataBackupServiceProvider),
  );
});

class DataSettingsScreen extends ConsumerStatefulWidget {
  const DataSettingsScreen({super.key});

  @override
  ConsumerState<DataSettingsScreen> createState() => _DataSettingsScreenState();
}

class _DataSettingsScreenState extends ConsumerState<DataSettingsScreen> {
  List<File> _snapshots = const [];

  @override
  void initState() {
    super.initState();
    _loadSnapshots();
  }

  Future<void> _loadSnapshots() async {
    try {
      final list = await ref.read(dataBackupServiceProvider).listAutoBackups();
      if (mounted) setState(() => _snapshots = list);
    } catch (_) {
      // Ignore in widget tests without path_provider platform channel.
    }
  }

  Future<void> _exportJson() async {
    final svc = ref.read(dataBackupServiceProvider);
    final payload = await svc.exportPayload();
    final content = payload.encode();
    await _saveOrShareFile('habit_tracker_backup.json', content);
  }

  Future<void> _exportCsv() async {
    final svc = ref.read(dataBackupServiceProvider);
    final csvs = await svc.exportCsv();
    await _saveOrShareFile('habits.csv', csvs.habitsCsv);
    await _saveOrShareFile('logs.csv', csvs.logsCsv);
  }

  Future<void> _pickAndImportCsv() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['csv'],
    );
    if (files.isEmpty || files.single.path == null) return;
    final raw = await File(files.single.path!).readAsString();
    final rawRows = AppCsvCodec.decodeRows(raw);
    if (rawRows.isEmpty || !mounted) return;

    final headers = [
      for (var i = 0; i < rawRows.first.length; i++)
        '$i: ${rawRows.first[i]}',
    ];
    var habitCol = 0;
    var dateCol = headers.length > 2 ? 2 : 0;
    var valueCol = headers.length > 3 ? 3 : 0;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Map CSV Columns'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                initialValue: habitCol,
                decoration: const InputDecoration(
                  labelText: 'Habit Name column',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (var i = 0; i < headers.length; i++)
                    DropdownMenuItem(value: i, child: Text(headers[i])),
                ],
                onChanged: (v) => setState(() => habitCol = v ?? 0),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                initialValue: dateCol,
                decoration: const InputDecoration(
                  labelText: 'Date (yyyy-MM-dd) column',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (var i = 0; i < headers.length; i++)
                    DropdownMenuItem(value: i, child: Text(headers[i])),
                ],
                onChanged: (v) => setState(() => dateCol = v ?? 0),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                initialValue: valueCol,
                decoration: const InputDecoration(
                  labelText: 'Value column',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (var i = 0; i < headers.length; i++)
                    DropdownMenuItem(value: i, child: Text(headers[i])),
                ],
                onChanged: (v) => setState(() => valueCol = v ?? 0),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Import'),
            ),
          ],
        ),
      ),
    );
    if (ok != true) return;

    final parsed = AppCsvCodec.parseMappedLogs(
      rawRows,
      CsvColumnMapping(
        habitNameColumn: habitCol,
        dateColumn: dateCol,
        valueColumn: valueCol,
      ),
    );
    final svc = ref.read(dataBackupServiceProvider);
    await svc.applyCsvLogsImport(parsed.rows);
    if (mounted) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Imported ${parsed.rows.length} CSV rows (${parsed.skipped} skipped).',
          ),
          action: SnackBarAction(
            label: 'Undo import',
            onPressed: () async {
              await svc.undoLastImport();
              if (mounted) setState(() {});
            },
          ),
        ),
      );
    }
  }

  Future<void> _exportWorkbook() async {
    final bytes = await ref.read(workbookServiceProvider).exportWorkbook();
    await _saveOrShareBytes('habit_tracker_workbook.xlsx', bytes);
  }

  Future<void> _pickAndImportWorkbook() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['xlsx'],
    );
    if (files.isEmpty || files.single.path == null) return;
    final bytes = await File(files.single.path!).readAsBytes();
    final parsed = WorkbookCodec.decode(bytes);
    if (!mounted) return;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Workbook Import Preview'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Habit logs: ${parsed.habitLogs.length}'),
            Text('Mock tests: ${parsed.testAttempts.length}'),
            Text('Workouts: ${parsed.workouts.length}'),
            Text('Night study sessions: ${parsed.nightSessions.length}'),
            Text('Skipped rows: ${parsed.skippedRows}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Import'),
          ),
        ],
      ),
    );
    if (ok == true) {
      final rollover =
          ref.read(appSettingsProvider).asData?.value.dayRolloverHour ?? 6;
      await ref
          .read(workbookServiceProvider)
          .applyWorkbookImport(parsed, rolloverHour: rollover);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Workbook imported (safety backup saved).')),
        );
      }
    }
  }

  Future<void> _saveOrShareFile(String filename, String content) async {
    await _saveOrShareBytes(filename, Uint8List.fromList(utf8.encode(content)));
  }

  Future<void> _saveOrShareBytes(String filename, Uint8List bytes) async {
    if (PlatformInfo.isDesktop) {
      final uri = await FilePicker.saveFile(
        dialogTitle: 'Save $filename',
        fileName: filename,
        bytes: bytes,
      );
      if (uri != null) {
        final filePath = uri.scheme == 'file' ? uri.toFilePath() : uri.path;
        await File(filePath).writeAsBytes(bytes);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Saved $filename')),
          );
        }
      }
      return;
    }

    final tmp = await getTemporaryDirectory();
    final file = File(p.join(tmp.path, filename));
    await file.writeAsBytes(bytes);
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));
  }

  Future<void> _pickAndImportJson() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (files.isEmpty || files.single.path == null) return;
    final raw = await File(files.single.path!).readAsString();
    await _previewAndApply(raw);
  }

  Future<void> _previewAndApply(String rawJson) async {
    final svc = ref.read(dataBackupServiceProvider);
    final ImportPreview preview;
    try {
      preview = await svc.previewImport(rawJson);
    } on FormatException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
      return;
    }
    if (!mounted) return;

    var mode = ImportMode.merge;
    final confirmCtrl = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Import Preview'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Habits: ${preview.habitsCount}'),
              Text('Logs: ${preview.logsCount}'),
              Text('Categories: ${preview.categoriesCount}'),
              Text('Matching IDs: ${preview.conflictsCount}'),
              const SizedBox(height: 12),
              DropdownButtonFormField<ImportMode>(
                initialValue: mode,
                decoration: const InputDecoration(
                  labelText: 'Import mode',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: ImportMode.merge,
                    child: Text('Merge (last-writer-wins)'),
                  ),
                  DropdownMenuItem(
                    value: ImportMode.copy,
                    child: Text('Import as copies (new IDs)'),
                  ),
                  DropdownMenuItem(
                    value: ImportMode.replace,
                    child: Text('Replace all data'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => mode = v);
                },
              ),
              if (mode == ImportMode.replace) ...[
                const SizedBox(height: 10),
                TextField(
                  controller: confirmCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Type REPLACE to confirm',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (mode == ImportMode.replace &&
                    confirmCtrl.text.trim() != 'REPLACE') {
                  return;
                }
                Navigator.of(ctx).pop(true);
              },
              child: const Text('Import'),
            ),
          ],
        ),
      ),
    );

    if (confirmed == true) {
      await svc.applyImport(preview.payload, mode);
      if (mounted) {
        setState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Import complete (safety backup saved).'),
            action: SnackBarAction(
              label: 'Undo import',
              onPressed: () async {
                await svc.undoLastImport();
                if (mounted) setState(() {});
              },
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final svc = ref.watch(dataBackupServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Data, Backups & Export')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Export', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          ListTile(
            leading: const Icon(Icons.download_outlined),
            title: const Text('Export JSON Backup (Full Fidelity)'),
            subtitle: const Text('Includes habits, logs, settings, and modules'),
            onTap: _exportJson,
          ),
          ListTile(
            leading: const Icon(Icons.table_chart_outlined),
            title: const Text('Export CSV (habits.csv + logs.csv)'),
            onTap: _exportCsv,
          ),
          ListTile(
            leading: const Icon(Icons.grid_on_outlined),
            title: const Text('Export Excel Workbook (.xlsx)'),
            subtitle: const Text('6-sheet layout (Habit Matrix, Mocks, Gym, Night Study)'),
            onTap: _exportWorkbook,
          ),
          const Divider(height: 24),
          Text('Import', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: const Text('Import JSON Backup'),
            subtitle: const Text('Preview counts before Merge, Copy, or Replace'),
            onTap: _pickAndImportJson,
          ),
          ListTile(
            leading: const Icon(Icons.upload_outlined),
            title: const Text('Import CSV (with column mapping)'),
            onTap: _pickAndImportCsv,
          ),
          ListTile(
            leading: const Icon(Icons.file_open_outlined),
            title: const Text('Import Excel Workbook (.xlsx)'),
            subtitle: const Text('Preview counts and skipped rows before import'),
            onTap: _pickAndImportWorkbook,
          ),
          if (svc.canUndoImport)
            ListTile(
              leading: const Icon(Icons.undo),
              title: const Text('Undo Last Import'),
              onTap: () async {
                await svc.undoLastImport();
                if (mounted) setState(() {});
              },
            ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekly Auto-Backups (Last 5)',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      'Automatically saves JSON + per-table CSV snapshots every 7 days',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: () async {
                  await svc.createAutoBackupSnapshot();
                  await _loadSnapshots();
                },
                icon: const Icon(Icons.save_outlined),
                label: const Text('Snapshot Now'),
              ),
            ],
          ),
          if (_snapshots.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('No local snapshots yet.'),
            )
          else
            for (final file in _snapshots)
              Card(
                child: ListTile(
                  title: Text(p.basename(file.path)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: () async {
                          final raw = await file.readAsString();
                          await _previewAndApply(raw);
                        },
                        child: const Text('Restore'),
                      ),
                      IconButton(
                        tooltip: 'Remove backup',
                        icon: Icon(
                          Icons.delete_outline,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        onPressed: () => _confirmAndRemoveSnapshot(file, svc),
                      ),
                    ],
                  ),
                ),
              ),
          const Divider(height: 28),
          ListTile(
            leading: Icon(
              Icons.delete_forever_outlined,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              'Reset All Local Data (Start Fresh)',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            subtitle: const Text(
              'Saves a safety backup first, then clears habits, logs, doubts & mocks',
            ),
            onTap: _confirmAndResetAllData,
          ),
        ],
      ),
    );
  }

  Future<void> _confirmAndRemoveSnapshot(
    File file,
    DataBackupService svc,
  ) async {
    final name = p.basename(file.path);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove Backup?'),
        content: Text('Delete local backup "$name"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await svc.deleteAutoBackup(file);
      await _loadSnapshots();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Removed backup "$name".')),
        );
      }
    }
  }

  Future<void> _confirmAndResetAllData() async {
    final confirmCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset All Local Data?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This will clear all habits, logs, doubts, mock alerts, and study/workout records on this device. A safety snapshot will be saved first.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: confirmCtrl,
              decoration: const InputDecoration(
                labelText: 'Type RESET to confirm',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (confirmCtrl.text.trim() != 'RESET') return;
              Navigator.of(ctx).pop(true);
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    confirmCtrl.dispose();

    if (ok == true) {
      await ref.read(dataBackupServiceProvider).resetAllLocalData();
      await ref.read(notificationServiceProvider).applySchedule(const []);
      if (mounted) {
        setState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('All local data cleared (safety backup saved).'),
          ),
        );
      }
    }
  }
}
