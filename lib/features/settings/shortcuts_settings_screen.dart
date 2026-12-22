import 'package:material_ui/material_ui.dart';

import '../../shared/shortcuts/app_shortcuts.dart';

Future<void> showShortcutHelpDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Keyboard Shortcuts'),
      content: SizedBox(
        width: 440,
        height: 360,
        child: ListView.builder(
          itemCount: kShortcutEntries.length,
          itemBuilder: (_, i) {
            final s = kShortcutEntries[i];
            return ListTile(
              dense: true,
              title: Text(s.description),
              subtitle: Text(s.scope),
              trailing: Chip(label: Text(s.keys)),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}

class ShortcutsSettingsScreen extends StatelessWidget {
  const ShortcutsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keyboard Shortcuts')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kShortcutEntries.length,
        itemBuilder: (_, i) {
          final s = kShortcutEntries[i];
          return Card(
            child: ListTile(
              title: Text(s.description),
              subtitle: Text(s.scope),
              trailing: Chip(label: Text(s.keys)),
            ),
          );
        },
      ),
    );
  }
}
