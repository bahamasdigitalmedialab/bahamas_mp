
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/app_colors.dart';

class PieChartSample2 extends StatefulWidget {
  final int length ;
  final String percentage ;
   const PieChartSample2({super.key,  required this.length, required this.percentage});

  @override
  State<StatefulWidget> createState() => PieChart2State();
}

class PieChart2State extends State<PieChartSample2> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.3,
      child: Row(
        children: <Widget>[
           SizedBox(
            height: 18.h,
          ),
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    touchCallback: (FlTouchEvent event, pieTouchResponse) {
                      setState(() {
                        if (!event.isInterestedForInteractions || pieTouchResponse == null || pieTouchResponse.touchedSection == null) {
                          touchedIndex = -1;
                          return;
                        }
                        touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
                      });
                    },
                  ),
                  borderData: FlBorderData(
                    show: false,
                  ),
                  sectionsSpace: 3.w,
                  centerSpaceRadius: 23.r,
                  sections: showingSections(widget.length, widget.percentage),
                ),
              ),
            ),
          ),
          //  Column(
          //   mainAxisAlignment: MainAxisAlignment.end,
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: <Widget>[
          //     Indicator(
          //       color: AppColors.primaryLight,
          //       text: 'First',
          //       isSquare: true,
          //     ),
          //     SizedBox(
          //       height: 4,
          //     ),
          //     Indicator(
          //       color: AppColors.primary,
          //       text: 'Second',
          //       isSquare: true,
          //     ),
          //     SizedBox(
          //       height: 4,
          //     ),
          //     Indicator(
          //       color: AppColors.secondary,
          //       text: 'Third',
          //       isSquare: true,
          //     ),
          //     SizedBox(
          //       height: 4,
          //     ),
          //     Indicator(
          //       color: AppColors.secondaryLight,
          //       text: 'Fourth',
          //       isSquare: true,
          //     ),
          //     SizedBox(
          //       height: 18,
          //     ),
          //   ],
          // ),
           SizedBox(
            width: 28.w,
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> showingSections(int length ,String percentage ) {
    return List.generate(length, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 15.sp : 10.sp;
      final radius = isTouched ? 50.w : 40.w;
      const shadows = [Shadow(color: Colors.black, blurRadius: 2)];
      switch (i) {
        case 0:
          // return PieChartSectionData(
          //   color: AppColors.primaryLight,
          //   value: 46,
          //   title: '100',
          //   radius: radius,
          //   titleStyle: GoogleFonts.montserrat(
          //     fontSize: fontSize,
          //     fontWeight: FontWeight.w700,
          //     color: AppColors.black,
          //     shadows: shadows,
          //   ),
          // );
        // case 1:
          return PieChartSectionData(
            color: AppColors.primary,
            value: 33,
            title:percentage,
            radius: radius,
            titleStyle: GoogleFonts.montserrat(
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
              shadows: shadows,
            ),
          );
        // case 2:
        //   return PieChartSectionData(
        //     color: AppColors.secondary,
        //     value: 21,
        //     title: '21%',
        //     radius: radius,
        //     titleStyle: GoogleFonts.montserrat(
        //       fontSize: fontSize,
        //       fontWeight: FontWeight.w700,
        //       color: AppColors.white,
        //       shadows: shadows,
        //     ),
        //   );
        // case 3:
        //   return PieChartSectionData(
        //     color: AppColors.secondaryLight,
        //     value: 15,
        //     title: '15%',
        //     radius: radius,
        //     titleStyle: TextStyle(
        //       fontSize: fontSize,
        //       fontWeight: FontWeight.bold,
        //       color: AppColors.grey,
        //       shadows: shadows,
        //     ),
        //   );
        default:
          throw Error();
      }
    });
  }
}
