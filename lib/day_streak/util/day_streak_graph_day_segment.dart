import 'package:clickless_graph/day_streak/model/day_streak_graph_day_state.dart';
import 'package:flutter/foundation.dart';

/// 하나의 도형으로 그려지는 날짜 구간.
///
/// 연속된 done은 한 구간으로 합쳐지고, 나머지는 하루가 한 구간이 된다.
@immutable
final class DayStreakGraphDaySegment {
  const DayStreakGraphDaySegment({
    required this.startIndex,
    required this.endIndex,
    required this.state,
  });

  final int startIndex;
  final int endIndex;

  /// 데이터가 없는 날짜는 null.
  final DayStreakGraphDayState? state;
}
