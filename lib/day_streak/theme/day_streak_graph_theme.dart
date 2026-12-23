import 'package:flutter/widgets.dart';

@immutable
final class DayStreakGraphTheme {
  const DayStreakGraphTheme({
    this.headerLabelTextStyle = defaultHeaderLabelTextStyle,
    this.headerSuffixTextStyle = defaultHeaderSuffixTextStyle,
    this.weekPrefixTextStyle = defaultWeekPrefixTextStyle,
    this.weekSuffixTextStyle = defaultWeekSuffixTextStyle,
    this.dayLabelTextStyle = defaultDayLabelTextStyle,
    this.completedWeekLabelTextStyle = defaultCompletedWeekLabelTextStyle,
    this.doneDayBackgroundColor = const Color(0xFF29A9FF),
    this.undoneDayBackgroundColor = const Color(0xFFFFFFFF),
    this.unknownDayBackgroundColor = const Color(0xFFDEE4EA),
    this.doneDayInnerIconColor = const Color(0xFFFFFFFF),
    this.undoneDayInnerIconColor = const Color(0xFF8D9BA8),
    this.unknownDayInnerIconColor = const Color(0xFF8D9BA8),
    this.nullDayColor = const Color(0xFFFFFFFF),
    this.weekBoxBackgroundColor = const Color(0xFFF2F5F8),
    this.daySize = 28,
    this.dayInnerIconSize = 24,
    this.weeksGap = 6,
    this.maxDayGap = 4,
    this.headerAndGraphGap = 6,
    this.dayCircleAndLabelGap = 6,
    this.weekBoxRadius = 8,
    this.weekBoxInnerPadding = const EdgeInsets.symmetric(
      vertical: 10,
      horizontal: 16,
    ),
  });

  final TextStyle headerLabelTextStyle;
  final TextStyle headerSuffixTextStyle;
  final TextStyle weekPrefixTextStyle;
  final TextStyle weekSuffixTextStyle;
  final TextStyle dayLabelTextStyle;
  final TextStyle completedWeekLabelTextStyle;

  final double daySize;
  final double dayInnerIconSize;

  final Color doneDayBackgroundColor;
  final Color undoneDayBackgroundColor;
  final Color unknownDayBackgroundColor;
  final Color doneDayInnerIconColor;
  final Color undoneDayInnerIconColor;
  final Color unknownDayInnerIconColor;
  final Color nullDayColor;
  final Color weekBoxBackgroundColor;

  final double weeksGap;
  final double maxDayGap;
  final double headerAndGraphGap;
  final double dayCircleAndLabelGap;

  final double weekBoxRadius;
  final EdgeInsetsGeometry weekBoxInnerPadding;

  static const TextStyle defaultHeaderLabelTextStyle = TextStyle(
    color: Color(0xFF54626F),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultHeaderSuffixTextStyle = TextStyle(
    color: Color(0xFF54626F),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultWeekPrefixTextStyle = TextStyle(
    color: Color(0xFF54626F),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultWeekSuffixTextStyle = TextStyle(
    color: Color(0xFF54626F),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultDayLabelTextStyle = TextStyle(
    color: Color(0xFF54626F),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultCompletedWeekLabelTextStyle = TextStyle(
    color: Color(0xFFFFFFFF),
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.24,
    height: 1.4,
  );

  DayStreakGraphTheme copyWith({
    TextStyle? headerLabelTextStyle,
    TextStyle? headerSuffixTextStyle,
    TextStyle? weekPrefixTextStyle,
    TextStyle? weekSuffixTextStyle,
    TextStyle? dayLabelTextStyle,
    TextStyle? completedWeekLabelTextStyle,
    Color? doneDayBackgroundColor,
    Color? undoneDayBackgroundColor,
    Color? unknownDayBackgroundColor,
    Color? doneDayInnerIconColor,
    Color? undoneDayInnerIconColor,
    Color? unknownDayInnerIconColor,
    Color? nullDayColor,
    Color? weekBoxBackgroundColor,
    double? daySize,
    double? dayInnerIconSize,
    double? weeksGap,
    double? maxDayGap,
    double? headerAndGraphGap,
    double? dayCircleAndLabelGap,
    double? weekBoxRadius,
    EdgeInsetsGeometry? weekBoxInnerPadding,
  }) => DayStreakGraphTheme(
    headerLabelTextStyle: headerLabelTextStyle ?? this.headerLabelTextStyle,
    headerSuffixTextStyle: headerSuffixTextStyle ?? this.headerSuffixTextStyle,
    weekPrefixTextStyle: weekPrefixTextStyle ?? this.weekPrefixTextStyle,
    weekSuffixTextStyle: weekSuffixTextStyle ?? this.weekSuffixTextStyle,
    dayLabelTextStyle: dayLabelTextStyle ?? this.dayLabelTextStyle,
    completedWeekLabelTextStyle:
        completedWeekLabelTextStyle ?? this.completedWeekLabelTextStyle,
    doneDayBackgroundColor:
        doneDayBackgroundColor ?? this.doneDayBackgroundColor,
    undoneDayBackgroundColor:
        undoneDayBackgroundColor ?? this.undoneDayBackgroundColor,
    unknownDayBackgroundColor:
        unknownDayBackgroundColor ?? this.unknownDayBackgroundColor,
    doneDayInnerIconColor: doneDayInnerIconColor ?? this.doneDayInnerIconColor,
    undoneDayInnerIconColor:
        undoneDayInnerIconColor ?? this.undoneDayInnerIconColor,
    unknownDayInnerIconColor:
        unknownDayInnerIconColor ?? this.unknownDayInnerIconColor,
    nullDayColor: nullDayColor ?? this.nullDayColor,
    weekBoxBackgroundColor:
        weekBoxBackgroundColor ?? this.weekBoxBackgroundColor,
    daySize: daySize ?? this.daySize,
    dayInnerIconSize: dayInnerIconSize ?? this.dayInnerIconSize,
    weeksGap: weeksGap ?? this.weeksGap,
    maxDayGap: maxDayGap ?? this.maxDayGap,
    headerAndGraphGap: headerAndGraphGap ?? this.headerAndGraphGap,
    dayCircleAndLabelGap: dayCircleAndLabelGap ?? this.dayCircleAndLabelGap,
    weekBoxRadius: weekBoxRadius ?? this.weekBoxRadius,
    weekBoxInnerPadding: weekBoxInnerPadding ?? this.weekBoxInnerPadding,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayStreakGraphTheme &&
          other.headerLabelTextStyle == headerLabelTextStyle &&
          other.headerSuffixTextStyle == headerSuffixTextStyle &&
          other.weekPrefixTextStyle == weekPrefixTextStyle &&
          other.weekSuffixTextStyle == weekSuffixTextStyle &&
          other.dayLabelTextStyle == dayLabelTextStyle &&
          other.completedWeekLabelTextStyle == completedWeekLabelTextStyle &&
          other.doneDayBackgroundColor == doneDayBackgroundColor &&
          other.undoneDayBackgroundColor == undoneDayBackgroundColor &&
          other.unknownDayBackgroundColor == unknownDayBackgroundColor &&
          other.doneDayInnerIconColor == doneDayInnerIconColor &&
          other.undoneDayInnerIconColor == undoneDayInnerIconColor &&
          other.unknownDayInnerIconColor == unknownDayInnerIconColor &&
          other.nullDayColor == nullDayColor &&
          other.weekBoxBackgroundColor == weekBoxBackgroundColor &&
          other.daySize == daySize &&
          other.dayInnerIconSize == dayInnerIconSize &&
          other.weeksGap == weeksGap &&
          other.maxDayGap == maxDayGap &&
          other.headerAndGraphGap == headerAndGraphGap &&
          other.dayCircleAndLabelGap == dayCircleAndLabelGap &&
          other.weekBoxRadius == weekBoxRadius &&
          other.weekBoxInnerPadding == weekBoxInnerPadding;

  @override
  int get hashCode => Object.hashAll([
    headerLabelTextStyle,
    headerSuffixTextStyle,
    weekPrefixTextStyle,
    weekSuffixTextStyle,
    dayLabelTextStyle,
    completedWeekLabelTextStyle,
    doneDayBackgroundColor,
    undoneDayBackgroundColor,
    unknownDayBackgroundColor,
    doneDayInnerIconColor,
    undoneDayInnerIconColor,
    unknownDayInnerIconColor,
    nullDayColor,
    weekBoxBackgroundColor,
    daySize,
    dayInnerIconSize,
    weeksGap,
    maxDayGap,
    headerAndGraphGap,
    dayCircleAndLabelGap,
    weekBoxRadius,
    weekBoxInnerPadding,
  ]);
}
