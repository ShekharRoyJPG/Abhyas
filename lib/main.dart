import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/db/database_provider.dart';
import 'features/widgets/widget_background_callback.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    HomeWidget.registerInteractivityCallback(widgetBackgroundCallback);
  }
  final container = ProviderContainer();
  // Open the database eagerly so Today renders from local SQLite immediately.
  container.read(appDatabaseProvider);
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const HabitTrackerApp(),
    ),
  );
}
