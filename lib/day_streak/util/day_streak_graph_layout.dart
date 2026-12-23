import 'dart:math';

import 'package:clickless_graph/common/util/get_max_text_size.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_data.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_day_state.dart';
import 'package:clickless_graph/day_streak/model/day_streak_graph_week_data.dart';
import 'package:clickless_graph/day_streak/theme/day_streak_graph_theme.dart';
import 'package:clickless_graph/day_streak/util/day_streak_graph_day_segment.dart';
import 'package:flutter/widgets.dart';

final class DayStreakGraphLayout {
  DayStreakGraphLayout({
    required this.width,
    required this.data,
    required this.theme,
    required this.textDirection,
  });

  /// 시안 기준(원 28)의 박수 이미지 크기와 오른쪽 여백 비율.
  static const _celebrateImageSizeRatio = 36 / 28;
  static const _celebrateImageRightGapRatio = 12 / 28;

  final double width;
  final DayStreakGraphData data;
  final DayStreakGraphTheme theme;
  final TextDirection textDirection;

  late final EdgeInsets _weekBoxPadding = theme.weekBoxInnerPadding.resolve(
    textDirection,
  );

  /// 모든 주가 공유하는 날짜 열의 개수.
  late final int dayCount = [
    ...data.headerLabels.map((label) => label.dayIndex),
    ...data.weeks.expand((week) => week.days).map((day) => day.index),
  ].fold(0, (acc, index) => max(acc, index + 1));

  late final double headerHeight = max(
    getMaxTextSize(
      data.headerLabels.map((label) => label.label),
      theme.headerLabelTextStyle,
    ).height,
    getMaxTextSize([?data.headerSuffix], theme.headerSuffixTextStyle).height,
  );

  late final Size _maxPrefixSize = getMaxTextSize(
    data.weeks.map((week) => week.prefix).nonNulls,
    theme.weekPrefixTextStyle,
  );

  late final Size _maxSuffixSize = getMaxTextSize(
    data.weeks.map((week) => week.suffix).nonNulls,
    theme.weekSuffixTextStyle,
  );

  /// prefix와 suffix가 모두 있으면 날짜들이 박스 중앙에 오도록 같은 너비를 준다.
  late final ({double left, double right}) _sideWidths = () {
    final left = _maxPrefixSize.width;
    final right = _maxSuffixSize.width;

    if (left == 0 || right == 0) {
      return (left: left, right: right);
    }

    return (left: max(left, right), right: max(left, right));
  }();

  late final double _daysAreaWidth =
      width - _weekBoxPadding.horizontal - _sideWidths.left - _sideWidths.right;

  /// 날짜 원 간 간격. 너비가 부족하면 음수가 되어 원끼리 겹친다.
  late final double dayGap = dayCount < 2
      ? 0
      : max(
          -theme.daySize,
          min(
            theme.maxDayGap,
            (_daysAreaWidth - theme.daySize * dayCount) / (dayCount - 1),
          ),
        );

  late final double _daysLeft = () {
    final daysWidth = theme.daySize * dayCount + dayGap * max(0, dayCount - 1);

    return _weekBoxPadding.left +
        _sideWidths.left +
        (_daysAreaWidth - daysWidth) / 2;
  }();

  late final double _dayRowHeight = [
    theme.daySize,
    _maxPrefixSize.height,
    _maxSuffixSize.height,
  ].reduce(max);

  late final List<Rect> weekBoxRects = () {
    final rects = <Rect>[];
    var top = headerHeight > 0 ? headerHeight + theme.headerAndGraphGap : 0.0;

    for (final week in data.weeks) {
      final dayLabelHeight = getMaxTextSize(
        week.days.map((day) => day.label).nonNulls,
        theme.dayLabelTextStyle,
      ).height;

      final height =
          _weekBoxPadding.vertical +
          _dayRowHeight +
          (dayLabelHeight > 0
              ? theme.dayCircleAndLabelGap + dayLabelHeight
              : 0);

      rects.add(Rect.fromLTWH(0, top, width, height));
      top += height + theme.weeksGap;
    }

    return rects;
  }();

  late final double height = weekBoxRects.isEmpty
      ? headerHeight
      : weekBoxRects.last.bottom;

  double getDayCenterX(int dayIndex) =>
      _daysLeft + theme.daySize / 2 + (theme.daySize + dayGap) * dayIndex;

  double getDayCenterY(int weekIndex) =>
      weekBoxRects[weekIndex].top + _weekBoxPadding.top + _dayRowHeight / 2;

  double getDayLabelTop(int weekIndex) =>
      getDayCenterY(weekIndex) + theme.daySize / 2 + theme.dayCircleAndLabelGap;

  double get weekPrefixLeft => _weekBoxPadding.left;

  double get weekSuffixRight => width - _weekBoxPadding.right;

  Rect getSegmentRect(int weekIndex, DayStreakGraphDaySegment segment) {
    final centerY = getDayCenterY(weekIndex);
    final radius = theme.daySize / 2;

    return Rect.fromLTRB(
      getDayCenterX(segment.startIndex) - radius,
      centerY - radius,
      getDayCenterX(segment.endIndex) + radius,
      centerY + radius,
    );
  }

  /// 모든 날짜가 done으로 이어진, 즉 한 주를 전부 달성한 구간인지 여부.
  bool isCompletedWeek(DayStreakGraphDaySegment segment) =>
      segment.state == DayStreakGraphDayState.done &&
      segment.startIndex == 0 &&
      segment.endIndex == dayCount - 1;

  /// 박수 이미지 영역. [segmentRect]의 오른쪽 아래에 놓이고 위로는 삐져나온다.
  Rect getCelebrateImageRect(Rect segmentRect) {
    final size = theme.daySize * _celebrateImageSizeRatio;

    return Rect.fromLTWH(
      segmentRect.right - theme.daySize * _celebrateImageRightGapRatio - size,
      segmentRect.bottom - size,
      size,
      size,
    );
  }

  /// 달성한 주의 체크 아이콘과 라벨이 함께 가운데 정렬되는 기준 x좌표.
  ///
  /// 박수 이미지가 있으면 이미지가 차지하는 만큼 왼쪽으로 밀린다.
  double getCompletedWeekContentCenterX(Rect segmentRect) =>
      data.showCelebrateImageAtCompletedWeek
      ? segmentRect.center.dx - getCelebrateImageRect(segmentRect).width / 2
      : segmentRect.center.dx;

  List<DayStreakGraphDaySegment> getSegments(DayStreakGraphWeekData week) {
    final states = {for (final day in week.days) day.index: day.state};
    final segments = <DayStreakGraphDaySegment>[];

    for (var start = 0; start < dayCount; start += 1) {
      final state = states[start];
      var end = start;

      if (state == DayStreakGraphDayState.done) {
        while (states[end + 1] == DayStreakGraphDayState.done) {
          end += 1;
        }
      }

      segments.add(
        DayStreakGraphDaySegment(
          startIndex: start,
          endIndex: end,
          state: state,
        ),
      );

      start = end;
    }

    return segments;
  }
}
