import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/habit.dart';
import '../../shared/widgets/color_picker.dart';

Future<void> showPillarsManagerDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _PillarsManagerDialog(),
  );
}

class _PillarsManagerDialog extends ConsumerStatefulWidget {
  const _PillarsManagerDialog();

  @override
  ConsumerState<_PillarsManagerDialog> createState() =>
      _PillarsManagerDialogState();
}

class _PillarsManagerDialogState extends ConsumerState<_PillarsManagerDialog> {
  final _nameCtrl = TextEditingController();
  final _weightCtrl = TextEditingController(text: '1.0');
  final Color _color = HabitColorPicker.palette.first;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _weightCtrl.dispose();
    super.dispose();
  }

  Future<void> _addPillar() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) return;
    final weight = double.tryParse(_weightCtrl.text.trim()) ?? 1.0;
    await ref.read(categoryRepositoryProvider).upsertCategory(
          Category(
            id: const Uuid().v4(),
            name: name,
            colorValue: _color.toARGB32(),
            iconKey: 'target',
            sortOrder: DateTime.now().millisecondsSinceEpoch.toDouble(),
            weight: weight <= 0 ? 1.0 : weight,
          ),
        );
    _nameCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider).asData?.value ?? const [];

    return AlertDialog(
      title: const Text('Categories & Pillars'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Pillar name',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _weightCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Weight',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _addPillar,
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (categories.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No pillars yet. Add one above.'),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: categories.length,
                  itemBuilder: (_, i) {
                    final c = categories[i];
                    return ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 10,
                        backgroundColor: Color(c.colorValue),
                      ),
                      title: Text(c.name),
                      subtitle: Text('Weight: ${c.weight}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(categoryRepositoryProvider)
                            .softDeleteCategory(c.id),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
