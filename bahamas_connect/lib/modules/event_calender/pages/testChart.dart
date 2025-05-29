import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';


class MoveTrackerWidget extends StatelessWidget {
  final List<ChartData> _chartData = [
    ChartData('00:00', 600),

    ChartData('01:00', 200),
    ChartData('02:00', 500),
    ChartData('03:00', 700),
    ChartData('04:00', 300),

    ChartData('12:00', 1500),
    ChartData('18:00', 1100),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Move',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '1105/1598 Kcal',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  // Circular Indicator
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Bar Chart
              SfCartesianChart(
                primaryXAxis: CategoryAxis(
                  majorGridLines: MajorGridLines(width: 0),
                  axisLine: AxisLine(width: 0),
                  labelStyle: TextStyle(color: Colors.grey[600]),
                ),
                primaryYAxis: NumericAxis(
                  minimum: 0,
                  maximum: 2000,
                  interval: 1000,
                  labelFormat: '{value} Kcal',
                  axisLine: AxisLine(width: 0),
                  majorTickLines: MajorTickLines(size: 0),
                  labelStyle: TextStyle(color: Colors.grey[600]),
                ),
                series: <CartesianSeries<ChartData, String>>[
                  // Bar Series

                  // Second Candle
                  ColumnSeries<ChartData, String>(
                    dataSource: _chartData,
                    xValueMapper: (ChartData data, _) => data.time,
                    yValueMapper: (ChartData data, _) => data.calories,
                    color: Colors.orange,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(5),
                      topRight: Radius.circular(5),
                    ),
                  ),
                ],
                tooltipBehavior: TooltipBehavior(enable: true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Data Model for Chart
class ChartData {
  final String time;
  final double calories;

  ChartData(this.time, this.calories);
}