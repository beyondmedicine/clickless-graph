import 'package:clickless_graph/day_streak/model/day_streak_graph_week_data.dart';
import 'package:flutter/foundation.dart';

@immutable
final class DayStreakGraphData {
  const DayStreakGraphData({
    required this.weeks,
    this.headerLabels = const [],
    this.headerSuffix,
    this.completedWeekLabel,
    this.showCelebrateImageAtCompletedWeek = false,
  });

  final List<DayStreakGraphWeekData> weeks;
  final List<({int dayIndex, String label})> headerLabels;
  final String? headerSuffix;
  final String? completedWeekLabel;
  final bool showCelebrateImageAtCompletedWeek;
}
