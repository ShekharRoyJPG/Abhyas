import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class OpenCommandPaletteIntent extends Intent {
  const OpenCommandPaletteIntent();
}

class NewHabitIntent extends Intent {
  const NewHabitIntent();
}

class SwitchSectionIntent extends Intent {
  const SwitchSectionIntent(this.index);
  final int index;
}

class OpenShortcutHelpIntent extends Intent {
  const OpenShortcutHelpIntent();
}

class ShortcutEntry {
  const ShortcutEntry({
    required this.scope,
    required this.keys,
    required this.description,
  });

  final String scope;
  final String keys;
  final String description;
}

const List<ShortcutEntry> kShortcutEntries = [
  ShortcutEntry(
    scope: 'Global',
    keys: 'Ctrl + K',
    description: 'Open command palette',
  ),
  ShortcutEntry(
    scope: 'Global',
    keys: 'Ctrl + N',
    description: 'Create new habit',
  ),
  ShortcutEntry(
    scope: 'Global',
    keys: 'Ctrl + 1..4',
    description: 'Switch between Today, Habits, Stats, Settings',
  ),
  ShortcutEntry(
    scope: 'Global',
    keys: '?',
    description: 'Show keyboard shortcuts help',
  ),
  ShortcutEntry(
    scope: 'Today',
    keys: 'Space / Enter',
    description: 'Complete focused habit or start/pause timer',
  ),
  ShortcutEntry(
    scope: 'Today',
    keys: '+ / -',
    description: 'Adjust numeric habit value',
  ),
  ShortcutEntry(
    scope: 'Today',
    keys: 'S / F / N / E',
    description: 'Skip, Freeze, Note, or Edit focused habit',
  ),
  ShortcutEntry(
    scope: 'Dialogs',
    keys: 'Esc',
    description: 'Close dialog',
  ),
];

/// Global keyboard shortcut bindings (Section 12).
final Map<ShortcutActivator, Intent> kGlobalShortcuts = {
  const SingleActivator(LogicalKeyboardKey.keyK, control: true):
      const OpenCommandPaletteIntent(),
  const SingleActivator(LogicalKeyboardKey.keyN, control: true):
      const NewHabitIntent(),
  const SingleActivator(LogicalKeyboardKey.digit1, control: true):
      const SwitchSectionIntent(0),
  const SingleActivator(LogicalKeyboardKey.digit2, control: true):
      const SwitchSectionIntent(1),
  const SingleActivator(LogicalKeyboardKey.digit3, control: true):
      const SwitchSectionIntent(2),
  const SingleActivator(LogicalKeyboardKey.digit4, control: true):
      const SwitchSectionIntent(3),
  const CharacterActivator('?'): const OpenShortcutHelpIntent(),
};
