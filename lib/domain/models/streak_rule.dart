import 'enums.dart';

/// Global or per-habit streak protection rules (Section 5 & 6).
class StreakRule {
  const StreakRule({
    this.allowedRestDaysPerWeek = 0,
    this.freezeEarnEveryNCompletions = 7,
    this.freezeMaxBalance = 2,
    this.autoPromptFreeze = true,
    this.partialCreditThreshold,
  });

  final int allowedRestDaysPerWeek;
  final int freezeEarnEveryNCompletions;
  final int freezeMaxBalance;
  final bool autoPromptFreeze;

  /// Optional 0.0–1.0 threshold (e.g. 0.80) where partial progress counts
  /// toward keeping a streak alive (Section 4).
  final double? partialCreditThreshold;

  Map<String, dynamic> toJson() => {
        'allowedRestDaysPerWeek': allowedRestDaysPerWeek,
        'freezeEarnEveryNCompletions': freezeEarnEveryNCompletions,
        'freezeMaxBalance': freezeMaxBalance,
        'autoPromptFreeze': autoPromptFreeze,
        if (partialCreditThreshold != null)
          'partialCreditThreshold': partialCreditThreshold,
      };

  factory StreakRule.fromJson(Map<String, dynamic> json) {
    return StreakRule(
      allowedRestDaysPerWeek:
          (json['allowedRestDaysPerWeek'] as num?)?.toInt() ?? 0,
      freezeEarnEveryNCompletions:
          (json['freezeEarnEveryNCompletions'] as num?)?.toInt() ?? 7,
      freezeMaxBalance: (json['freezeMaxBalance'] as num?)?.toInt() ?? 2,
      autoPromptFreeze: json['autoPromptFreeze'] as bool? ?? true,
      partialCreditThreshold:
          (json['partialCreditThreshold'] as num?)?.toDouble(),
    );
  }
}

/// A habit reminder configuration (Section 5 & 9).
class ReminderConfig {
  const ReminderConfig({
    required this.id,
    required this.minutesSinceMidnight,
    this.daysMask,
    this.smart = true,
    this.enabled = true,
    this.style = ReminderStyle.notification,
  });

  final String id;
  final int minutesSinceMidnight;
  final int? daysMask;
  final bool smart;
  final bool enabled;
  final ReminderStyle style;

  Map<String, dynamic> toJson() => {
        'id': id,
        'minutesSinceMidnight': minutesSinceMidnight,
        'daysMask': daysMask,
        'smart': smart,
        'enabled': enabled,
        'style': style.name,
      };

  factory ReminderConfig.fromJson(Map<String, dynamic> json) {
    final styleName = json['style'] as String? ?? 'notification';
    return ReminderConfig(
      id: json['id'] as String? ?? '',
      minutesSinceMidnight:
          (json['minutesSinceMidnight'] as num?)?.toInt() ?? 540,
      daysMask: (json['daysMask'] as num?)?.toInt(),
      smart: json['smart'] as bool? ?? true,
      enabled: json['enabled'] as bool? ?? true,
      style: ReminderStyle.values.firstWhere(
        (e) => e.name == styleName,
        orElse: () => ReminderStyle.notification,
      ),
    );
  }
}

/// Tiny fallback target that keeps a streak alive (Section 17.10).
class MinimumVersion {
  const MinimumVersion({
    required this.targetValue,
    this.label,
  });

  final double targetValue;
  final String? label;

  Map<String, dynamic> toJson() => {
        'targetValue': targetValue,
        'label': label,
      };

  factory MinimumVersion.fromJson(Map<String, dynamic> json) {
    return MinimumVersion(
      targetValue: (json['targetValue'] as num?)?.toDouble() ?? 1.0,
      label: json['label'] as String?,
    );
  }
}
