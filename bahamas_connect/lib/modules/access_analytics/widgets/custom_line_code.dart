import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CustomLineCode extends StatelessWidget {
  final Color color;
  const CustomLineCode({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        minX: 0,
        maxX: 6,
        minY: 0,
        maxY: 6,
        titlesData: FlTitlesData(show: false),
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            color: color,
            barWidth: 2,
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  color,
                  Color(0xFFFFFDFD),
                ],
              ),
            ),
            spots: const [
              FlSpot(0, 3),
              FlSpot(1, 2),
              FlSpot(2, 4),
              FlSpot(3, 3.5),
              FlSpot(4, 5),
              FlSpot(5, 4),
              FlSpot(6, 6),
            ],
            dotData: FlDotData(
              show: true,
              checkToShowDot: (spot, _) => spot.x == 4,
              getDotPainter: (spot, percent, barData, index) {
                if (spot.x == 4) {
                  return FlDotCirclePainter(
                    radius: 8,
                    color: color,
                    strokeWidth: 4,
                    strokeColor: Colors.white,
                  );
                }
                return FlDotCirclePainter(radius: 0);
              },
            ),
          ),
        ],
        extraLinesData: ExtraLinesData(
          verticalLines: [
            VerticalLine(
              x: 4,
              color: color,
              strokeWidth: 2,
              dashArray: [6, 4],
            ),
          ],
        ),
      ),
    );
  }
}
