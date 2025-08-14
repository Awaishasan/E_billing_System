import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/user_controllers/line_chart_controlller.dart';

class LineChartCard extends StatelessWidget {
  LineChartCard({super.key});
  final controller = Get.put(LineData());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LineData>(
      builder: (_) {
        return Card(
          color: Colors.black,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bill OverView",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 20),
              AspectRatio(
                aspectRatio: 16 / 6,
                child: LineChart(

                  LineChartData(

                    lineTouchData: LineTouchData(handleBuiltInTouches: true),
                    gridData: FlGridData(show: false),
                    titlesData: FlTitlesData(
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            return controller.bottomTitle[value.toInt()] != null
                                ? SideTitleWidget(
                                  child: Text(
                                    controller.bottomTitle[value.toInt()]
                                        .toString(),
                                    style: TextStyle(
                                      fontSize: 12,color: Colors.grey[400]
                                    ),
                                  ),
                                  meta: meta,
                                )
                                : SizedBox();
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            return controller.leftTitle[value.toInt()] != null
                                ? SideTitleWidget(
                              child: Text(
                                controller.leftTitle[value.toInt()]
                                    .toString(),
                                style: TextStyle(
                                    fontSize: 12,color: Colors.grey[400]
                                ),
                              ),
                              meta: meta,
                            )
                                : SizedBox();
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        color: Color(0xff88b2ac),
                        barWidth: 2.5,
                        belowBarData: BarAreaData(
                          gradient: LinearGradient(colors: [
                            Color(0xff88b2ac),
                            Colors.transparent
                          ],),
                          show: true,
                        ),
                        dotData: FlDotData(show: false),
                        spots: controller.sport
                      )


                    ],
                      minX: 0,
                    maxX: 120,
                    maxY: 105,
                    minY: -5,

                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
