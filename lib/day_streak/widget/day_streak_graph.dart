import 'package:clickless_graph/day_streak/model/day_streak_graph_data.dart';
import 'package:clickless_graph/day_streak/theme/day_streak_graph_theme.dart';
import 'package:clickless_graph/day_streak/util/day_streak_graph_layout.dart';
import 'package:clickless_graph/day_streak/widget/day_streak_graph_painter.dart';
import 'package:flutter/widgets.dart';

/// 너비는 부모를 채우고, 높이는 [data]와 [theme]에 따라 결정된다.
final class DayStreakGraph extends StatelessWidget {
  const DayStreakGraph({super.key, required this.data, required this.theme});

  final DayStreakGraphData data;
  final DayStreakGraphTheme theme;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textDirection =
            Directionality.maybeOf(context) ?? TextDirection.ltr;

        final layout = DayStreakGraphLayout(
          width: constraints.maxWidth,
          data: data,
          theme: theme,
          textDirection: textDirection,
        );

        return RepaintBoundary(
          child: CustomPaint(
            size: Size(layout.width, layout.height),
            painter: DayStreakGraphPainter(
              data: data,
              theme: theme,
              textDirection: textDirection,
            ),
          ),
        );
      },
    );
  }
}
