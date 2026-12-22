import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/db/database_provider.dart';
import '../../data/import_export/template_service.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/templates/starter_pack.dart';

final starterPacksProvider = FutureProvider<List<StarterPack>>((ref) {
  return TemplateService(ref.watch(appDatabaseProvider)).loadBundledPacks();
});

class TemplatesGalleryScreen extends ConsumerWidget {
  const TemplatesGalleryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final packsAsync = ref.watch(starterPacksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Starter Packs & Templates')),
      body: packsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load templates: $e')),
        data: (packs) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: packs.length,
          itemBuilder: (ctx, i) {
            final pack = packs[i];
            return Card(
              child: ListTile(
                title: Text(pack.name),
                subtitle: Text(
                  '${pack.description}\n${pack.habits.length} habits${pack.subjects.isNotEmpty ? ' · ${pack.subjects.length} subjects' : ''}',
                ),
                isThreeLine: true,
                trailing: FilledButton.tonal(
                  onPressed: () => _previewAndInstall(ctx, ref, pack),
                  child: const Text('Preview'),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _previewAndInstall(
    BuildContext context,
    WidgetRef ref,
    StarterPack pack,
  ) async {
    final selected = <int>{for (var i = 0; i < pack.habits.length; i++) i};
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(pack.name),
          content: SizedBox(
            width: 420,
            height: 360,
            child: ListView.builder(
              itemCount: pack.habits.length,
              itemBuilder: (_, idx) {
                final h = pack.habits[idx];
                return CheckboxListTile(
                  dense: true,
                  title: Text(h.name),
                  subtitle: Text('${h.mode.name} · target ${h.target}'),
                  value: selected.contains(idx),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        selected.add(idx);
                      } else {
                        selected.remove(idx);
                      }
                    });
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text('Add (${selected.length})'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final rollover =
          ref.read(appSettingsProvider).asData?.value.dayRolloverHour ?? 4;
      await TemplateService(ref.read(appDatabaseProvider)).applyPack(
        pack,
        selectedHabitIndices: selected,
        rolloverHour: rollover,
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Added ${pack.name}')),
        );
      }
    }
  }
}
