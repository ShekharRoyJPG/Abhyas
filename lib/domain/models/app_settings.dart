import 'enums.dart';
import 'streak_rule.dart';

/// Pure-Dart application settings model (Sections 5 & 17.4).
class AppSettings {
  const AppSettings({
    this.themeMode = AppThemeMode.dark,
    this.accentColor = 0xFF8B5CF6,
    this.primaryColor,
    this.backgroundColorOverride,
    this.fontFamilyKey = 'inter',
    this.textScale = 1.0,
    this.cardStyle = CardStyle.expanded,
    this.cornerRadius = 16.0,
    this.defaultViewMode = ViewMode.list,
    this.groupBy = HabitGroupBy.none,
    this.weekStartsOn = DateTime.monday,
    this.dayRolloverHour = 4,
    this.backfillWindowDays = 0,
    this.haptics = true,
    this.reduceMotion = false,
    this.streakRule = const StreakRule(),
    this.perfectDayThreshold = 0.80,
    this.partialCreditScoring = false,
    this.quietHoursStart,
    this.quietHoursEnd,
    this.eveningNudgeTime,
    this.weeklyReviewDay = DateTime.sunday,
    this.weeklyReviewTime = 1200,
    this.defaultSnoozeMinutes = 10,
    this.closeToTray = true,
    this.launchAtStartup = false,
    this.pointsAndBadgesEnabled = false,
    this.dashboardLayout = defaultDashboardLayout,
  });

  static const List<String> defaultDashboardLayout = [
    'countdown',
    'habitPct',
    'dayNightHours',
    'gymSessions',
    'bestStreak',
    'mockAvg',
    'insights',
    'scorecard',
    'pillarTable',
    'pacing',
  ];

  final AppThemeMode themeMode;
  final int accentColor;
  final int? primaryColor;
  final int? backgroundColorOverride;
  final String fontFamilyKey;
  final double textScale;
  final CardStyle cardStyle;
  final double cornerRadius;
  final ViewMode defaultViewMode;
  final HabitGroupBy groupBy;
  final int weekStartsOn;
  final int dayRolloverHour;
  final int backfillWindowDays;
  final bool haptics;
  final bool reduceMotion;
  final StreakRule streakRule;
  final double perfectDayThreshold;
  final bool partialCreditScoring;
  final int? quietHoursStart;
  final int? quietHoursEnd;
  final int? eveningNudgeTime;
  final int weeklyReviewDay;
  final int weeklyReviewTime;
  final int defaultSnoozeMinutes;
  final bool closeToTray;
  final bool launchAtStartup;
  final bool pointsAndBadgesEnabled;
  final List<String> dashboardLayout;
}
