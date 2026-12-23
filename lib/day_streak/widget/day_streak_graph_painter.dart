import 'package:clickless_graph/common/util/canvas_extension.dart';
import 'package:clickless_graph/common/util/get_text_size.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_data.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_day_state.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_week_data.dart';
import 'package:clickless_graph/day_streak/theme/day_streak_graph_theme.dart';
import 'package:clickless_graph/day_streak/util/canvas_celebrate_image_extension.dart';
import 'package:clickless_graph/day_streak/util/day_streak_graph_day_segment.dart';
import 'package:clickless_graph/day_streak/util/day_streak_graph_layout.dart';
import 'package:flutter/widgets.dart';

final class DayStreakGraphPainter extends CustomPainter {
  DayStreakGraphPainter({
    required this.data,
    required this.theme,
    required this.textDirection,
  });

  final DayStreakGraphData data;
  final DayStreakGraphTheme theme;
  final TextDirection textDirection;

  late DayStreakGraphLayout layout;

  /// 아래 아이콘 좌표와 선 두께의 기준이 되는 크기.
  static const _iconViewBoxSize = 24.0;
  static const _iconStrokeWidth = 1.5;

  @override
  bool shouldRepaint(covariant DayStreakGraphPainter oldDelegate) {
    return oldDelegate.data != data ||
        oldDelegate.theme != theme ||
        oldDelegate.textDirection != textDirection;
  }

  @override
  void paint(Canvas canvas, Size size) {
    layout = DayStreakGraphLayout(
      width: size.width,
      data: data,
      theme: theme,
      textDirection: textDirection,
    );

    _drawHeader(canvas);

    for (final (weekIndex, week) in data.weeks.indexed) {
      _drawWeek(canvas, week, weekIndex);
    }
  }

  void _drawHeader(Canvas canvas) {
    final centerY = layout.headerHeight / 2;

    for (final (:dayIndex, :label) in data.headerLabels) {
      _drawAlignedText(
        canvas,
        label,
        theme.headerLabelTextStyle,
        Offset(layout.getDayCenterX(dayIndex), centerY),
        Alignment.center,
      );
    }

    final suffix = data.headerSuffix;

    if (suffix != null) {
      _drawAlignedText(
        canvas,
        suffix,
        theme.headerSuffixTextStyle,
        Offset(layout.width, centerY),
        Alignment.centerRight,
      );
    }
  }

  void _drawWeek(Canvas canvas, DayStreakGraphWeekData week, int weekIndex) {
    // 배경 박스 그리기
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        layout.weekBoxRects[weekIndex],
        Radius.circular(theme.weekBoxRadius),
      ),
      Paint()..color = theme.weekBoxBackgroundColor,
    );

    final centerY = layout.getDayCenterY(weekIndex);
    final prefix = week.prefix;
    final suffix = week.suffix;

    if (prefix != null) {
      _drawAlignedText(
        canvas,
        prefix,
        theme.weekPrefixTextStyle,
        Offset(layout.weekPrefixLeft, centerY),
        Alignment.centerLeft,
      );
    }

    if (suffix != null) {
      _drawAlignedText(
        canvas,
        suffix,
        theme.weekSuffixTextStyle,
        Offset(layout.weekSuffixRight, centerY),
        Alignment.centerRight,
      );
    }

    // 날짜 그리기. 겹치는 경우 뒤쪽 날짜가 위로 온다.
    for (final segment in layout.getSegments(week)) {
      _drawSegment(canvas, segment, weekIndex);
    }

    // 날짜 라벨 그리기
    for (final day in week.days) {
      final label = day.label;

      if (label == null) {
        continue;
      }

      _drawAlignedText(
        canvas,
        label,
        theme.dayLabelTextStyle,
        Offset(
          layout.getDayCenterX(day.index),
          layout.getDayLabelTop(weekIndex),
        ),
        Alignment.topCenter,
      );
    }
  }

  void _drawSegment(
    Canvas canvas,
    DayStreakGraphDaySegment segment,
    int weekIndex,
  ) {
    final rect = layout.getSegmentRect(weekIndex, segment);

    final backgroundColor = switch (segment.state) {
      DayStreakGraphDayState.done => theme.doneDayBackgroundColor,
      DayStreakGraphDayState.undone => theme.undoneDayBackgroundColor,
      DayStreakGraphDayState.unknown => theme.unknownDayBackgroundColor,
      null => theme.nullDayColor,
    };

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(theme.daySize / 2)),
      Paint()..color = backgroundColor,
    );

    if (layout.isCompletedWeek(segment)) {
      _drawCompletedWeekContent(canvas, rect);

      return;
    }

    switch (segment.state) {
      case DayStreakGraphDayState.done:
        _drawIcon(
          canvas,
          _checkIconPath,
          rect.center,
          theme.doneDayInnerIconColor,
        );
      case DayStreakGraphDayState.undone:
        _drawIcon(
          canvas,
          _closeIconPath,
          rect.center,
          theme.undoneDayInnerIconColor,
        );
      case DayStreakGraphDayState.unknown:
        _drawIcon(
          canvas,
          _minusIconPath,
          rect.center,
          theme.unknownDayInnerIconColor,
        );
      case null: // do nothing
    }
  }

  void _drawCompletedWeekContent(Canvas canvas, Rect rect) {
    final label = data.completedWeekLabel;
    final iconSize = theme.dayInnerIconSize;

    final labelWidth = label == null
        ? 0.0
        : getTextSize(
            label,
            theme.completedWeekLabelTextStyle,
            textDirection: textDirection,
          ).width;

    final left =
        layout.getCompletedWeekContentCenterX(rect) -
        (iconSize + labelWidth) / 2;

    _drawIcon(
      canvas,
      _checkIconPath,
      Offset(left + iconSize / 2, rect.center.dy),
      theme.doneDayInnerIconColor,
    );

    if (label != null) {
      _drawAlignedText(
        canvas,
        label,
        theme.completedWeekLabelTextStyle,
        Offset(left + iconSize, rect.center.dy),
        Alignment.centerLeft,
      );
    }

    if (data.showCelebrateImageAtCompletedWeek) {
      canvas.drawCelebrateImage(layout.getCelebrateImageRect(rect));
    }
  }

  void _drawIcon(Canvas canvas, Path path, Offset center, Color color) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(theme.dayInnerIconSize / _iconViewBoxSize);
    canvas.translate(-_iconViewBoxSize / 2, -_iconViewBoxSize / 2);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = _iconStrokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.restore();
  }

  /// [alignment]에 해당하는 텍스트 영역의 지점이 [anchor]에 오도록 그린다.
  void _drawAlignedText(
    Canvas canvas,
    String text,
    TextStyle style,
    Offset anchor,
    Alignment alignment,
  ) {
    final textSize = getTextSize(text, style, textDirection: textDirection);

    canvas.drawText(
      text,
      style,
      anchor - alignment.alongSize(textSize),
      textDirection: textDirection,
    );
  }

  static final _checkIconPath = Path()
    ..moveTo(8, 13)
    ..lineTo(10, 15)
    ..lineTo(16, 9);

  static final _closeIconPath = Path()
    ..moveTo(8, 8)
    ..lineTo(16, 16)
    ..moveTo(16, 8)
    ..lineTo(8, 16);

  static final _minusIconPath = Path()
    ..moveTo(8, 12)
    ..lineTo(16, 12);
}
