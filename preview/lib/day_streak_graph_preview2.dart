import 'package:clickless_graph/day_streak/model/day_streak_graph_data.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_day_data.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_day_state.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_week_data.dart';
import 'package:clickless_graph/day_streak/theme/day_streak_graph_theme.dart';
import 'package:clickless_graph/day_streak/widget/day_streak_graph.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DayStreakGraphPreview2App());
}

final class DayStreakGraphPreview2App extends StatelessWidget {
  const DayStreakGraphPreview2App({super.key});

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
              theme: const DayStreakGraphTheme(
                daySize: 36,
                dayInnerIconSize: 28,
                maxDayGap: double.infinity,
                weekBoxInnerPadding: EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
              ),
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
    DayStreakGraphDayData(index: index, state: state, label: '${index + 1}일'),
];

final _sampleData = DayStreakGraphData(
  weeks: [
    DayStreakGraphWeekData(
      days: _days([_done, _unknown, _undone, _done, _unknown, _undone, _done]),
    ),
  ],
);
