import 'package:clickless_graph/day_streak/model/day_streak_graph_data.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_day_data.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_day_state.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_week_data.dart';
import 'package:clickless_graph/day_streak/theme/day_streak_graph_theme.dart';
import 'package:clickless_graph/day_streak/widget/day_streak_graph.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DayStreakGraphPreview1App());
}

final class DayStreakGraphPreview1App extends StatelessWidget {
  const DayStreakGraphPreview1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: DayStreakGraph(
              data: _sampleData,
              theme: const DayStreakGraphTheme(),
            ),
          ),
        ),
      ),
    );
  }
}

const _done = DayStreakGraphDayState.done;
const _undone = DayStreakGraphDayState.undone;
const _unknown = DayStreakGraphDayState.unknown;

List<DayStreakGraphDayData> _days(List<DayStreakGraphDayState> states) => [
  for (final (index, state) in states.indexed)
    DayStreakGraphDayData(index: index, state: state),
];

final _sampleData = DayStreakGraphData(
  headerLabels: [
    for (var i = 0; i < 7; i += 1) (dayIndex: i, label: '${i + 1}일'),
  ],
  headerSuffix: '평균 3',
  completedWeekLabel: '연속 달성',
  showCelebrateImageAtCompletedWeek: true,
  weeks: [
    DayStreakGraphWeekData(
      prefix: '1주 차',
      suffix: '3번',
      days: _days([_done, _unknown, _undone, _done, _unknown, _undone, _done]),
    ),
    DayStreakGraphWeekData(
      prefix: '2주 차',
      suffix: '0번',
      days: _days([
        _unknown,
        _undone,
        _unknown,
        _undone,
        _unknown,
        _undone,
        _unknown,
      ]),
    ),
    DayStreakGraphWeekData(
      prefix: '3주 차',
      suffix: '0번',
      days: _days([_done, _unknown, _done, _undone, _done, _done, _done]),
    ),
    DayStreakGraphWeekData(
      prefix: '4주 차',
      suffix: '3번',
      days: _days([_done, _unknown, _undone, _done, _unknown, _undone, _done]),
    ),
    DayStreakGraphWeekData(
      prefix: '5주 차',
      suffix: '7번',
      days: _days([_done, _done, _done, _done, _done, _done, _done]),
    ),
    DayStreakGraphWeekData(
      prefix: '6주 차',
      suffix: '0번',
      days: _days([_unknown, _undone, _unknown, _undone]),
    ),
  ],
);
