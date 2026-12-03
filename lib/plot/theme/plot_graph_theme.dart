import 'package:flutter/material.dart';

final class PlotGraphTheme {
  const PlotGraphTheme({
    this.backgroundColor = Colors.white,
    this.axisLineColor = const Color(0xFFDEE4EA),
    this.disabledColor = const Color(0xFFC5D0DA),
    this.axisMarkingLineColor = const Color(0xFFC5D0DA),
    this.indicatorLineColor = const Color(0xFFC5D0DA),
    this.trendLineColor = const Color(0xFFC5D0DA),
    this.axisLineWidth = 1.5,
    this.markingLineWidth = 0.5,
    this.pointSize = 6,
    this.barWidth = 20,
    this.titleLineAndTopOfGraphGap = 24,
    this.axisMarkingLabelAndVerticalAxisGap = 4,
    this.axisMarkingLabelAndHorizontalAxisGap = 5,
    this.verticalAxisLabelAndTopOfGraphGap = 16,
    this.pointLabelAndPointGap = 6,
    this.legendAndBottomOfGraphGap = 16,
    this.legendItemsGap = 16,
    this.legendPointAndLegendLabelGap = 6,
    this.yAxisAndbothDataXEndGap,
    this.axisMarkingLabelTextStyle = defaultAxisMarkingLabelTextStyle,
    this.verticalAxisLabelTextStyle = defaultVerticalAxisLabelTextStyle,
    this.pointLabelTextStyle = defaultPointLabelTextStyle,
    this.indicatorLineLabelTextStyle = defaultIndicatorLineLabelTextStyle,
    this.legendTextStyle = defaultLegendTextStyle,
    this.titleTextStyle = defaultTitleTextStyle,
  });

  final Color backgroundColor;
  final Color axisLineColor;
  final Color disabledColor;
  final Color axisMarkingLineColor;
  final Color indicatorLineColor;
  final Color trendLineColor;

  final double axisLineWidth;
  final double markingLineWidth;
  final double pointSize;
  final double barWidth;

  final double titleLineAndTopOfGraphGap;
  final double axisMarkingLabelAndVerticalAxisGap;
  final double axisMarkingLabelAndHorizontalAxisGap;
  final double verticalAxisLabelAndTopOfGraphGap;
  final double pointLabelAndPointGap;
  final double legendAndBottomOfGraphGap;
  final double legendItemsGap;
  final double legendPointAndLegendLabelGap;
  final double? yAxisAndbothDataXEndGap;

  final TextStyle axisMarkingLabelTextStyle;
  final TextStyle verticalAxisLabelTextStyle;
  final TextStyle pointLabelTextStyle;
  final TextStyle indicatorLineLabelTextStyle;
  final TextStyle legendTextStyle;
  final TextStyle titleTextStyle;

  static const TextStyle defaultAxisMarkingLabelTextStyle = TextStyle(
    color: Color(0xFF8D9BA8),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultVerticalAxisLabelTextStyle = TextStyle(
    color: Color(0xFF8D9BA8),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultPointLabelTextStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultIndicatorLineLabelTextStyle = TextStyle(
    color: Color(0xFF8D9BA8),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultLegendTextStyle = TextStyle(
    color: Color(0xFF8D9BA8),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.4,
  );
  static const TextStyle defaultTitleTextStyle = TextStyle(
    color: Color(0xFF232C35),
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.48,
    height: 1.4,
  );

  PlotGraphTheme copyWith({
    Color? backgroundColor,
    Color? axisLineColor,
    Color? disabledColor,
    Color? axisMarkingLineColor,
    Color? indicatorLineColor,
    Color? trendLineColor,
    double? axisLineWidth,
    double? markingLineWidth,
    double? pointSize,
    double? barWidth,
    double? titleLineAndTopOfGraphGap,
    double? axisMarkingLabelAndVerticalAxisGap,
    double? axisMarkingLabelAndHorizontalAxisGap,
    double? verticalAxisLabelAndTopOfGraphGap,
    double? pointLabelAndPointGap,
    double? legendAndBottomOfGraphGap,
    double? legendItemsGap,
    double? legendPointAndLegendLabelGap,
    double? yAxisAndbothDataXEndGap = double.nan,
    TextStyle? axisMarkingLabelTextStyle,
    TextStyle? verticalAxisLabelTextStyle,
    TextStyle? pointLabelTextStyle,
    TextStyle? indicatorLineLabelTextStyle,
    TextStyle? legendTextStyle,
    TextStyle? titleTextStyle,
  }) => PlotGraphTheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    axisLineColor: axisLineColor ?? this.axisLineColor,
    disabledColor: disabledColor ?? this.disabledColor,
    axisMarkingLineColor: axisMarkingLineColor ?? this.axisMarkingLineColor,
    indicatorLineColor: indicatorLineColor ?? this.indicatorLineColor,
    trendLineColor: trendLineColor ?? this.trendLineColor,
    axisLineWidth: axisLineWidth ?? this.axisLineWidth,
    markingLineWidth: markingLineWidth ?? this.markingLineWidth,
    pointSize: pointSize ?? this.pointSize,
    barWidth: barWidth ?? this.barWidth,
    titleLineAndTopOfGraphGap:
        titleLineAndTopOfGraphGap ?? this.titleLineAndTopOfGraphGap,
    axisMarkingLabelAndVerticalAxisGap:
        axisMarkingLabelAndVerticalAxisGap ??
        this.axisMarkingLabelAndVerticalAxisGap,
    axisMarkingLabelAndHorizontalAxisGap:
        axisMarkingLabelAndHorizontalAxisGap ??
        this.axisMarkingLabelAndHorizontalAxisGap,
    verticalAxisLabelAndTopOfGraphGap:
        verticalAxisLabelAndTopOfGraphGap ??
        this.verticalAxisLabelAndTopOfGraphGap,
    pointLabelAndPointGap: pointLabelAndPointGap ?? this.pointLabelAndPointGap,
    legendAndBottomOfGraphGap:
        legendAndBottomOfGraphGap ?? this.legendAndBottomOfGraphGap,
    legendItemsGap: legendItemsGap ?? this.legendItemsGap,
    legendPointAndLegendLabelGap:
        legendPointAndLegendLabelGap ?? this.legendPointAndLegendLabelGap,
    yAxisAndbothDataXEndGap:
        !(yAxisAndbothDataXEndGap != null && yAxisAndbothDataXEndGap.isNaN)
        ? yAxisAndbothDataXEndGap
        : this.yAxisAndbothDataXEndGap,
    axisMarkingLabelTextStyle:
        axisMarkingLabelTextStyle ?? this.axisMarkingLabelTextStyle,
    verticalAxisLabelTextStyle:
        verticalAxisLabelTextStyle ?? this.verticalAxisLabelTextStyle,
    pointLabelTextStyle: pointLabelTextStyle ?? this.pointLabelTextStyle,
    indicatorLineLabelTextStyle:
        indicatorLineLabelTextStyle ?? this.indicatorLineLabelTextStyle,
    legendTextStyle: legendTextStyle ?? this.legendTextStyle,
    titleTextStyle: titleTextStyle ?? this.titleTextStyle,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlotGraphTheme &&
          backgroundColor == other.backgroundColor &&
          axisLineColor == other.axisLineColor &&
          disabledColor == other.disabledColor &&
          axisMarkingLineColor == other.axisMarkingLineColor &&
          indicatorLineColor == other.indicatorLineColor &&
          trendLineColor == other.trendLineColor &&
          axisLineWidth == other.axisLineWidth &&
          markingLineWidth == other.markingLineWidth &&
          pointSize == other.pointSize &&
          barWidth == other.barWidth &&
          titleLineAndTopOfGraphGap == other.titleLineAndTopOfGraphGap &&
          axisMarkingLabelAndVerticalAxisGap ==
              other.axisMarkingLabelAndVerticalAxisGap &&
          axisMarkingLabelAndHorizontalAxisGap ==
              other.axisMarkingLabelAndHorizontalAxisGap &&
          verticalAxisLabelAndTopOfGraphGap ==
              other.verticalAxisLabelAndTopOfGraphGap &&
          pointLabelAndPointGap == other.pointLabelAndPointGap &&
          legendAndBottomOfGraphGap == other.legendAndBottomOfGraphGap &&
          legendItemsGap == other.legendItemsGap &&
          legendPointAndLegendLabelGap == other.legendPointAndLegendLabelGap &&
          yAxisAndbothDataXEndGap == other.yAxisAndbothDataXEndGap &&
          axisMarkingLabelTextStyle == other.axisMarkingLabelTextStyle &&
          verticalAxisLabelTextStyle == other.verticalAxisLabelTextStyle &&
          pointLabelTextStyle == other.pointLabelTextStyle &&
          indicatorLineLabelTextStyle == other.indicatorLineLabelTextStyle &&
          legendTextStyle == other.legendTextStyle &&
          titleTextStyle == other.titleTextStyle;

  @override
  int get hashCode => Object.hashAll([
    backgroundColor,
    axisLineColor,
    disabledColor,
    axisMarkingLineColor,
    indicatorLineColor,
    trendLineColor,
    axisLineWidth,
    markingLineWidth,
    pointSize,
    barWidth,
    titleLineAndTopOfGraphGap,
    axisMarkingLabelAndVerticalAxisGap,
    axisMarkingLabelAndHorizontalAxisGap,
    verticalAxisLabelAndTopOfGraphGap,
    pointLabelAndPointGap,
    legendAndBottomOfGraphGap,
    legendItemsGap,
    legendPointAndLegendLabelGap,
    yAxisAndbothDataXEndGap,
    axisMarkingLabelTextStyle,
    verticalAxisLabelTextStyle,
    pointLabelTextStyle,
    indicatorLineLabelTextStyle,
    legendTextStyle,
    titleTextStyle,
  ]);
}
