import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:home_widget/home_widget.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'data/db/database_provider.dart';
import 'data/import_export/data_backup_service.dart';
import 'data/notifications/notification_service.dart';
import 'data/repositories/doubt_and_mock_alert_repository.dart';
import 'data/repositories/habit_repository.dart';
import 'data/repositories/repositories_provider.dart';
import 'domain/models/app_settings.dart';
import 'domain/models/enums.dart';
import 'features/command_palette/command_palette_dialog.dart';
import 'features/habit_detail/habit_detail_screen.dart';
import 'features/habit_editor/habit_editor_screen.dart';
import 'features/habits/habits_screen.dart';
import 'features/modules/mocks_and_errors_screen.dart';
import 'features/modules/study_doubts_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/user_profile_provider.dart';
import 'features/settings/app_lock_screen.dart';
import 'features/settings/reminder_reliability_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/settings/shortcuts_settings_screen.dart';
import 'features/stats/stats_screen.dart';
import 'features/sync_setup/sync_controller.dart';
import 'features/today/today_screen.dart';
import 'shared/shortcuts/app_shortcuts.dart';
import 'shared/theme/app_theme.dart';
import 'shared/widgets/adaptive_scaffold.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

String _translateWidgetUri(Uri uri) {
  final target = uri.host.isNotEmpty
      ? uri.host
      : uri.path.replaceAll('/', '').trim();
  return switch (target) {
    'stats' => '/stats',
    'habits' => '/habits',
    'doubts' => '/doubts',
    'settings' => '/settings',
    'today' || 'new_habit' || _ => '/today',
  };
}

final _routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/today',
    redirect: (context, state) {
      if (state.uri.scheme == 'abhyas') {
        return _translateWidgetUri(state.uri);
      }
      return null;
    },
    onException: (context, state, router) {
      router.go(_translateWidgetUri(state.uri));
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveScaffold(
            currentIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) {
              navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              );
            },
            destinations: const [
              NavDestinationItem(
                label: 'Today',
                icon: Icons.today_outlined,
                selectedIcon: Icons.today,
              ),
              NavDestinationItem(
                label: 'Habits',
                icon: Icons.check_circle_outline,
                selectedIcon: Icons.check_circle,
              ),
              NavDestinationItem(
                label: 'Stats',
                icon: Icons.bar_chart_outlined,
                selectedIcon: Icons.bar_chart,
              ),
              NavDestinationItem(
                label: 'Doubts',
                icon: Icons.help_center_outlined,
                selectedIcon: Icons.help_center,
              ),
              NavDestinationItem(
                label: 'Settings',
                icon: Icons.settings_outlined,
                selectedIcon: Icons.settings,
              ),
            ],
            body: navigationShell,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/today',
                builder: (context, state) => const TodayScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/habits',
                builder: (context, state) => const HabitsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/stats',
                builder: (context, state) => const StatsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/doubts',
                builder: (context, state) => const StudyDoubtsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/settings/reminders/reliability',
        builder: (context, state) => const ReminderReliabilityScreen(),
      ),
    ],
  );
});

class HabitTrackerApp extends ConsumerStatefulWidget {
  const HabitTrackerApp({super.key});

  @override
  ConsumerState<HabitTrackerApp> createState() => _HabitTrackerAppState();
}

class _HabitTrackerAppState extends ConsumerState<HabitTrackerApp>
    with WidgetsBindingObserver {
  Timer? _syncTimer;
  Timer? _reminderDebounce;
  StreamSubscription<Uri?>? _widgetClickSub;
  StreamSubscription<String>? _notifTapSub;
  bool _tutorialLaunched = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _postFrameInit();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _healReminderScheduleIfAny();
    }
  }

  Future<void> _healReminderScheduleIfAny() async {
    try {
      final db = ref.read(appDatabaseProvider);
      final habits = await HabitRepository(db).watchActiveHabits().first;
      final doubtRepo = DoubtAndMockAlertRepository(db);
      final doubts = await doubtRepo.watchDoubts().first;
      final mockAlerts = await doubtRepo.watchPriorityMockAlerts().first;
      final hasReminders = habits.any((h) => h.reminders.any((r) => r.enabled)) ||
          doubts.any((d) => !d.isSolved) ||
          mockAlerts.any((m) => !m.isCompleted);
      if (!hasReminders) return;
      await ref.read(notificationServiceProvider).rebuildFromDatabase(db);
    } catch (_) {
      // Ignore in widget tests or before DB/notifications initialize.
    }
  }

  void _handleWidgetLaunchUri(Uri? uri) {
    if (!mounted || uri == null) return;
    ref.read(_routerProvider).go(_translateWidgetUri(uri));
    if (uri.host == 'new_habit') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final navCtx = _rootNavigatorKey.currentContext;
        if (navCtx != null) openHabitEditor(navCtx);
      });
    }
  }

  void _handleNotificationPayload(String? payload) {
    if (!mounted || payload == null || payload.isEmpty) return;
    final parts = payload.split(':');
    final kind = parts.first;
    if (kind == 'habit' && parts.length >= 2) {
      final habitId = parts[1];
      _rootNavigatorKey.currentState?.push(
        MaterialPageRoute<void>(
          builder: (_) => HabitDetailScreen(habitId: habitId),
        ),
      );
    } else if (kind == 'doubt') {
      ref.read(_routerProvider).go('/doubts');
    } else if (kind == 'mock') {
      _rootNavigatorKey.currentState?.push(
        MaterialPageRoute<void>(
          builder: (_) => const MocksAndErrorsScreen(),
        ),
      );
    } else if (kind == 'test') {
      ref.read(_routerProvider).push('/settings/reminders/reliability');
    }
  }

  Future<void> _postFrameInit() async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        await FlutterDisplayMode.setHighRefreshRate();
      } catch (_) {
        // Ignore on devices/tests without display mode support.
      }
      try {
        final initialUri = await HomeWidget.initiallyLaunchedFromHomeWidget();
        _handleWidgetLaunchUri(initialUri);
        _widgetClickSub = HomeWidget.widgetClicked.listen(_handleWidgetLaunchUri);
      } catch (_) {
        // Ignore in tests or when home_widget channel is unavailable.
      }
    }
    unawaited(_healReminderScheduleIfAny());
    if (!kIsWeb && !Platform.environment.containsKey('FLUTTER_TEST')) {
      try {
        await DataBackupService(ref.read(appDatabaseProvider))
            .runWeeklyAutoBackupIfDue();
      } catch (_) {}
      try {
        final notifSvc = ref.read(notificationServiceProvider);
        _notifTapSub =
            notifSvc.onNotificationTap.listen(_handleNotificationPayload);
        final launchPayload = await notifSvc.getInitialNotificationPayload();
        if (launchPayload != null) {
          _handleNotificationPayload(launchPayload);
        }
      } catch (_) {}
    }
    _syncTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      if (!mounted) return;
      final syncState = ref.read(syncControllerProvider);
      if (syncState.stage == SyncSetupStage.signedIn) {
        ref.read(syncControllerProvider.notifier).syncNow();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _reminderDebounce?.cancel();
    _notifTapSub?.cancel();
    _widgetClickSub?.cancel();
    _syncTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb && !Platform.environment.containsKey('FLUTTER_TEST')) {
      ref.listen(allLogsProvider, (_, _) {
        _reminderDebounce?.cancel();
        _reminderDebounce = Timer(
          const Duration(seconds: 2),
          () => unawaited(_healReminderScheduleIfAny()),
        );
      });
    }
    final router = ref.watch(_routerProvider);
    final profile = ref.watch(userProfileProvider);
    if (profile.loaded && !profile.hasSeenTutorial && !_tutorialLaunched) {
      _tutorialLaunched = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final navCtx = _rootNavigatorKey.currentContext;
        if (navCtx != null) {
          Navigator.of(navCtx).push(
            MaterialPageRoute<void>(
              fullscreenDialog: true,
              builder: (_) => const OnboardingScreen(),
            ),
          );
        }
      });
    }
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();

    final accent = Color(settings.accentColor);
    final primaryOverride =
        settings.primaryColor != null ? Color(settings.primaryColor!) : null;
    final bgOverride = settings.backgroundColorOverride != null
        ? Color(settings.backgroundColorOverride!)
        : null;
    final fontFamily = AppTheme.resolveFontFamily(settings.fontFamilyKey);
    final isAmoled = settings.themeMode == AppThemeMode.amoled;

    final flutterThemeMode = switch (settings.themeMode) {
      AppThemeMode.system => ThemeMode.system,
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.dark || AppThemeMode.amoled => ThemeMode.dark,
    };

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(
        brightness: Brightness.light,
        accentColor: accent,
        primaryOverride: primaryOverride,
        backgroundOverride: bgOverride,
        cardStyle: settings.cardStyle,
        cornerRadius: settings.cornerRadius,
        fontFamily: fontFamily,
      ),
      darkTheme: AppTheme.build(
        brightness: Brightness.dark,
        accentColor: accent,
        primaryOverride: primaryOverride,
        backgroundOverride: bgOverride,
        isAmoled: isAmoled,
        cardStyle: settings.cardStyle,
        cornerRadius: settings.cornerRadius,
        fontFamily: fontFamily,
      ),
      themeMode: flutterThemeMode,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final combinedScale =
            mq.textScaler.scale(1.0) * settings.textScale.clamp(0.8, 1.4);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: TextScaler.linear(combinedScale),
          ),
          child: Shortcuts(
            shortcuts: kGlobalShortcuts,
            child: Actions(
              actions: {
                OpenCommandPaletteIntent:
                    CallbackAction<OpenCommandPaletteIntent>(
                  onInvoke: (_) {
                    final navCtx = _rootNavigatorKey.currentContext;
                    if (navCtx != null) showCommandPaletteDialog(navCtx);
                    return null;
                  },
                ),
                NewHabitIntent: CallbackAction<NewHabitIntent>(
                  onInvoke: (_) {
                    final navCtx = _rootNavigatorKey.currentContext;
                    if (navCtx != null) openHabitEditor(navCtx);
                    return null;
                  },
                ),
                SwitchSectionIntent: CallbackAction<SwitchSectionIntent>(
                  onInvoke: (intent) {
                    const routes = ['/today', '/habits', '/stats', '/settings'];
                    if (intent.index >= 0 && intent.index < routes.length) {
                      router.go(routes[intent.index]);
                    }
                    return null;
                  },
                ),
                OpenShortcutHelpIntent: CallbackAction<OpenShortcutHelpIntent>(
                  onInvoke: (_) {
                    final navCtx = _rootNavigatorKey.currentContext;
                    if (navCtx != null) showShortcutHelpDialog(navCtx);
                    return null;
                  },
                ),
              },
              child: Focus(
                autofocus: true,
                child: AppLockGate(
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        );
      },
      routerConfig: router,
    );
  }
}
