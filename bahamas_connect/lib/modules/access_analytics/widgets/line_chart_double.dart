import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_colors.dart';

// final List<FlSpot> resolvedData = [
//   FlSpot(0, 0), // MON
//   FlSpot(1, 0), // TUE
//   FlSpot(2, 0), // WED
//   FlSpot(3, 0), // THU
//   FlSpot(4, 267), // FRI
//   FlSpot(5, 220), // SAT
//   FlSpot(6, 70), // SUN
// ];

// final List<FlSpot> raisedData = [
//   FlSpot(0, 0),
//   FlSpot(1, 0),
//   FlSpot(2, 0),
//   FlSpot(3, 0),
//   FlSpot(4, 282),
//   FlSpot(5, 160),
//   FlSpot(6, 100),
// ];

LineChart resolutionRateChart(
    List<FlSpot> resolvedData, List<FlSpot> raisedData, double interval) {
  return LineChart(
    LineChartData(
      minY: 0,
      maxY: interval,
      borderData: FlBorderData(
        show: false,
      ),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: interval / 2,
            getTitlesWidget: (value, _) => Text(
              value.toInt().toString(),
              style: TextStyle(fontSize: 8.sp),
            ),
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, _) {
              const days = ["MON", "TUE", 'WED', "THU", 'FRI', "SAT", "SUN"];
              return Text(days[value.toInt()],
                  style: const TextStyle(fontSize: 12));
            },
          ),
        ),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: FlGridData(
        show: true,
        horizontalInterval: 100,
        drawVerticalLine: false,
      ),
      lineBarsData: [
        LineChartBarData(
          spots: resolvedData,
          isCurved: true,
          color: const Color(0xFF5BADC8),
          barWidth: 2,
          dotData: FlDotData(show: false),
        ),
        LineChartBarData(
          spots: raisedData,
          isCurved: true,
          color: const Color(0xFFE0862D),
          barWidth: 2,
          belowBarData: BarAreaData(
            show: true,
            color: const Color(0xFFE0862D).withOpacity(0.2),
          ),
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, bar, index) {
              if (spot.x == 4) {
                return FlDotCirclePainter(
                  radius: 1,
                  color: AppColors.secondary,
                  strokeWidth: 4,
                  strokeColor: const Color(0xFFE0862D),
                );
              }
              return FlDotCirclePainter(
                radius: 0,
                color: Colors.transparent,
              );
            },
          ),
        ),
      ],
      lineTouchData: LineTouchData(
        getTouchedSpotIndicator: (barData, spotIndexes) {
          return spotIndexes.map((index) {
            return TouchedSpotIndicatorData(
              FlLine(color: Colors.transparent),
              FlDotData(show: true),
            );
          }).toList();
        },
        // touchTooltipData: LineTouchTooltipData(
        //   getTooltipColor: (touchedSpot) {
        //     return AppColors.secondary;
        //   },
        //   tooltipRoundedRadius: 8,
        //   getTooltipItems: (touchedSpots) {
        //     return [
        //       LineTooltipItem(
        //         'April 2025\n',
        //         const TextStyle(
        //           color: Colors.white,
        //           fontWeight: FontWeight.bold,
        //         ),
        //       ),
        //       LineTooltipItem(
        //         'Resolved  : 267\n',
        //         const TextStyle(color: Color(0xFF5BADC8)),
        //       ),
        //       LineTooltipItem(
        //         'Raised    : 282',
        //         const TextStyle(color: Color(0xFFE0862D)),
        //       ),
        //     ];
        //   },
        // ),
      ),
    ),
  );
}
