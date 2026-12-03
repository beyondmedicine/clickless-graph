import 'package:clickless_graph/plot/model/plot_graph_axis.dart';
import 'package:clickless_graph/plot/model/plot_graph_axis_marking.dart';
import 'package:clickless_graph/plot/model/plot_graph_data.dart';
import 'package:clickless_graph/plot/model/plot_graph_point.dart';
import 'package:clickless_graph/plot/model/plot_graph_point_group.dart';
import 'package:clickless_graph/plot/model/plot_graph_point_label.dart';
import 'package:clickless_graph/plot/model/plot_graph_point_label_type.dart';
import 'package:clickless_graph/plot/theme/plot_graph_theme.dart';
import 'package:clickless_graph/plot/widget/plot_graph.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const PlotGraphPreview6App());
}

final class PlotGraphPreview6App extends StatelessWidget {
  const PlotGraphPreview6App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: PlotGraph(
              data: _sampleData,
              theme: PlotGraphTheme(
                axisMarkingLineColor: Color(0xFFDEE4EA),
                yAxisAndbothDataXEndGap: 30,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const _red = Color(0xFFFF4545);
const _blue = Color(0xFF1CA4FF);

final _sampleData = PlotGraphData(
  xAxis: PlotGraphAxis(
    min: 0,
    max: 6,
    markers: [
      PlotGraphAxisMarking(value: 0, label: '기초'),
      PlotGraphAxisMarking(value: 6, label: '6주 차'),
    ],
    showLine: true,
  ),
  leftYAxis: PlotGraphAxis(
    min: 0,
    max: 84,
    markers: [
      PlotGraphAxisMarking(value: 84, label: '84', showLine: true),
      PlotGraphAxisMarking(value: 24, label: '24', showLine: true),
      PlotGraphAxisMarking(value: 0, label: '0'),
    ],
  ),
  groups: [
    PlotGraphPointGroup(
      lineWidth: 1,
      underLineGradationColor: _blue.withValues(alpha: 0.16),
      points: [
        PlotGraphPoint(
          x: 0,
          y: 84,
          color: _red,
          labels: [
            PlotGraphPointLabel(
              text: '84점',
              type: PlotGraphPointLabelType.point,
            ),
          ],
        ),
        PlotGraphPoint(
          x: 6,
          y: 0,
          color: _blue,
          labels: [
            PlotGraphPointLabel(
              text: '0점',
              type: PlotGraphPointLabelType.point,
            ),
          ],
        ),
      ],
    ),
  ],
);
