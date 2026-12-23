import 'dart:async';
import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class EmployeeTasksChart extends StatefulWidget {
  const EmployeeTasksChart({
    super.key,
    required this.assigned,
    required this.completed,
  });

  final List<int> assigned;

  final List<int> completed;

  @override
  State<EmployeeTasksChart> createState() => _EmployeeTasksChartState();
}

class _EmployeeTasksChartState extends State<EmployeeTasksChart> {
  List<Color> gradientColors = [
    const Color.fromARGB(255, 26, 162, 77),
    const Color.fromARGB(255, 93, 203, 108),
  ];
  double xValue = 0;
  double step = 0.05;

  late Timer timer;
  var limitCount = 100;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(milliseconds: 40), (timer) {
      while (widget.assigned.length > limitCount) {
        widget.assigned.removeAt(0);
        widget.completed.removeAt(0);
      }
      setState(() {
        widget.assigned.add(FlSpot(xValue, math.sin(xValue)) as int);
        widget.completed.add(FlSpot(xValue, math.cos(xValue)) as int);
      });
      xValue += step;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 360),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16, right: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SectionTitle(title: 'Tasks Completed'),
                ),
                Text(
                  'Last 30 Days',
                  style: Get.theme.textTheme.titleMedium
                      ?.copyWith(color: Get.theme.disabledColor),
                ),
              ],
            ),
          ),
          8.vspace,
          Expanded(
            child: Card(
              child: Padding(
                padding: (16.0, 24.0).symmetricPadding,
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      verticalInterval: 1,
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: Get.theme.disabledColor,
                          strokeWidth: 0.2,
                        );
                      },
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 30,
                          interval: 1,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            int index = value.toInt() + 1;

                            Widget text;
                            // if (index < widget.assigned.length &&
                            //     index >= 0) {
                            //   text = Text(
                            //       widget.assigned[index].date!
                            //           .substring(5),
                            //       style:
                            //           theme.textTheme.labelSmall?.copyWith(
                            //         color: theme.disabledColor,
                            //       ));
                            // } else {
                            text = Text(index.toString(),
                                style: Get.textTheme.labelSmall
                                    ?.copyWith(color: Get.theme.disabledColor));
                            // }

                            return SideTitleWidget(
                              meta: meta,
                              child: text,
                            );
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 5,
                          reservedSize: 24,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                value.toInt().toString(),
                                style: Get.textTheme.labelSmall
                                    ?.copyWith(color: Get.theme.disabledColor),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(
                      show: false,
                      border: Border(
                        bottom: BorderSide(color: Get.theme.disabledColor),
                        left: BorderSide(color: Get.theme.disabledColor),
                      ),
                    ),
                    minX: 0,
                    maxX: widget.assigned.length - 1,
                    minY: 0,
                    maxY: maximumHeight(),
                    lineBarsData: [
                      LineChartBarData(
                        barWidth: 4,

                        // belowBarData: BarAreaData(
                        //   show: true,
                        //   color:
                        //       Get.theme.colorScheme.secondary.withOpacity(0.3),
                        // ),
                        color: Get.theme.colorScheme.secondary,
                        dotData: const FlDotData(
                          show: false,
                        ),
                        isCurved: true,

                        isStrokeCapRound: false,
                        spots: assignedTasksSpots(),
                      ),
                      LineChartBarData(
                        barWidth: 4,
                        // belowBarData: BarAreaData(
                        //   show: true,
                        //   color: Get.theme.colorScheme.primary.withOpacity(0.3),
                        // ),
                        color: Get.theme.colorScheme.primary,
                        dotData: const FlDotData(
                          show: false,
                        ),
                        isCurved: true,
                        isStrokeCapRound: true,
                        spots: completedTasksSpots(),
                      ),
                    ],
                    lineTouchData: LineTouchData(
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipColor: (LineBarSpot spot) =>
                            Get.theme.scaffoldBackgroundColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<FlSpot> assignedTasksSpots() {
    List<FlSpot> spots = [];

    for (var (i, e) in widget.assigned.indexed) {
      spots.add(FlSpot(i.toDouble(), e.toDouble()));
    }

    return spots;
  }

  List<FlSpot> completedTasksSpots() {
    List<FlSpot> spots = [];

    for (var (i, e) in widget.completed.indexed) {
      spots.add(FlSpot(i.toDouble(), e.toDouble()));
    }

    return spots;
  }

  double maximumHeight() {
    int maxHeight = 10;

    for (int e in widget.assigned) {
      if ((e) >= maxHeight) {
        int remaining = (e) % 5;
        int extras = 5 - remaining;
        maxHeight = (e) + 5 + extras;
      }
    }

    return maxHeight.toDouble();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }
}
