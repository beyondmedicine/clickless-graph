import 'package:clickless_graph/day_streak/model/day_streak_graph_day_data.dart';
import 'package:flutter/foundation.dart';

@immutable
final class DayStreakGraphWeekData {
  const DayStreakGraphWeekData({this.prefix, this.suffix, required this.days});

  final String? prefix;
  final String? suffix;
  final List<DayStreakGraphDayData> days;
}
