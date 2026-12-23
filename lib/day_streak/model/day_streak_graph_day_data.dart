import 'package:clickless_graph/day_streak/model/day_streak_graph_day_state.dart';
import 'package:flutter/foundation.dart';

@immutable
final class DayStreakGraphDayData {
  const DayStreakGraphDayData({
    required this.index,
    required this.state,
    this.label,
  });

  final int index;
  final DayStreakGraphDayState state;
  final String? label;
}
