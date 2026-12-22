import 'dart:convert';
import 'package:drift/drift.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';
import '../db/database.dart';
import 'mappers.dart';

class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<AppSettings> watchSettings() {
    return (_db.select(_db.appSettingsTable)
          ..where((t) => t.id.equals('app')))
        .watchSingleOrNull()
        .map((row) =>
            row == null ? const AppSettings() : DbMappers.settingsFromRow(row));
  }

  Future<void> updateSettings({
    AppThemeMode? themeMode,
    int? accentColor,
    int? primaryColor,
    bool clearPrimaryColor = false,
    int? backgroundColorOverride,
    bool clearBackgroundColorOverride = false,
    String? fontFamilyKey,
    double? textScale,
    ViewMode? defaultViewMode,
    HabitGroupBy? groupBy,
    CardStyle? cardStyle,
    double? cornerRadius,
    int? weekStartsOn,
    int? dayRolloverHour,
    int? backfillWindowDays,
    bool? haptics,
    bool? reduceMotion,
    int? allowedRestDaysPerWeek,
    int? freezeEarnEveryNCompletions,
    int? freezeMaxBalance,
    bool? autoPromptFreeze,
    double? perfectDayThreshold,
    bool? partialCreditScoring,
    bool? pointsAndBadgesEnabled,
    int? quietHoursStart,
    bool clearQuietHours = false,
    int? quietHoursEnd,
    int? eveningNudgeTime,
    bool clearEveningNudge = false,
    int? defaultSnoozeMinutes,
    bool? closeToTray,
    bool? launchAtStartup,
    List<String>? dashboardLayout,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.appSettingsTable)..where((t) => t.id.equals('app')))
        .write(
      AppSettingsTableCompanion(
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
        themeMode: themeMode != null ? Value(themeMode) : const Value.absent(),
        accentColor:
            accentColor != null ? Value(accentColor) : const Value.absent(),
        primaryColor: clearPrimaryColor
            ? const Value(null)
            : (primaryColor != null
                ? Value(primaryColor)
                : const Value.absent()),
        backgroundColorOverride: clearBackgroundColorOverride
            ? const Value(null)
            : (backgroundColorOverride != null
                ? Value(backgroundColorOverride)
                : const Value.absent()),
        fontFamilyKey:
            fontFamilyKey != null ? Value(fontFamilyKey) : const Value.absent(),
        textScale: textScale != null ? Value(textScale) : const Value.absent(),
        defaultViewMode: defaultViewMode != null
            ? Value(defaultViewMode)
            : const Value.absent(),
        groupBy: groupBy != null ? Value(groupBy) : const Value.absent(),
        cardStyle: cardStyle != null ? Value(cardStyle) : const Value.absent(),
        cornerRadius:
            cornerRadius != null ? Value(cornerRadius) : const Value.absent(),
        weekStartsOn:
            weekStartsOn != null ? Value(weekStartsOn) : const Value.absent(),
        dayRolloverHour: dayRolloverHour != null
            ? Value(dayRolloverHour)
            : const Value.absent(),
        backfillWindowDays: backfillWindowDays != null
            ? Value(backfillWindowDays)
            : const Value.absent(),
        haptics: haptics != null ? Value(haptics) : const Value.absent(),
        reduceMotion:
            reduceMotion != null ? Value(reduceMotion) : const Value.absent(),
        allowedRestDaysPerWeek: allowedRestDaysPerWeek != null
            ? Value(allowedRestDaysPerWeek)
            : const Value.absent(),
        freezeEarnEveryNCompletions: freezeEarnEveryNCompletions != null
            ? Value(freezeEarnEveryNCompletions)
            : const Value.absent(),
        freezeMaxBalance: freezeMaxBalance != null
            ? Value(freezeMaxBalance)
            : const Value.absent(),
        autoPromptFreeze: autoPromptFreeze != null
            ? Value(autoPromptFreeze)
            : const Value.absent(),
        perfectDayThreshold: perfectDayThreshold != null
            ? Value(perfectDayThreshold)
            : const Value.absent(),
        partialCreditScoring: partialCreditScoring != null
            ? Value(partialCreditScoring)
            : const Value.absent(),
        pointsAndBadgesEnabled: pointsAndBadgesEnabled != null
            ? Value(pointsAndBadgesEnabled)
            : const Value.absent(),
        quietHoursStart: clearQuietHours
            ? const Value(null)
            : (quietHoursStart != null
                ? Value(quietHoursStart)
                : const Value.absent()),
        quietHoursEnd: clearQuietHours
            ? const Value(null)
            : (quietHoursEnd != null
                ? Value(quietHoursEnd)
                : const Value.absent()),
        eveningNudgeTime: clearEveningNudge
            ? const Value(null)
            : (eveningNudgeTime != null
                ? Value(eveningNudgeTime)
                : const Value.absent()),
        defaultSnoozeMinutes: defaultSnoozeMinutes != null
            ? Value(defaultSnoozeMinutes)
            : const Value.absent(),
        closeToTray:
            closeToTray != null ? Value(closeToTray) : const Value.absent(),
        launchAtStartup: launchAtStartup != null
            ? Value(launchAtStartup)
            : const Value.absent(),
        dashboardLayoutJson: dashboardLayout != null
            ? Value(jsonEncode(dashboardLayout))
            : const Value.absent(),
      ),
    );
  }
}
