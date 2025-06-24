
import 'dart:developer';

import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/home/provider/dashboard_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_date_time_formatter.dart';
import '../provider/home_provider.dart';

class HorizontalDatePicker extends StatefulWidget {
  const HorizontalDatePicker({super.key});

  @override
  _HorizontalDatePickerState createState() => _HorizontalDatePickerState();
}

class _HorizontalDatePickerState extends State<HorizontalDatePicker> {
  List<DateTime> get next7Days {
    return List.generate(30, (index) {
      return DateTime.now().add(Duration(days: index));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(builder: (context, homeProvider, child) {

      return Container(
        height: 100,
        margin: EdgeInsets.only(top: 5),
        padding: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
        ),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: next7Days.length,
          itemBuilder: (context, index) {
            final date = next7Days[index];
            final isSelected = date.day == homeProvider.selectedDate.day &&
                date.month == homeProvider.selectedDate.month &&
                date.year == homeProvider.selectedDate.year;

            return GestureDetector(
              onTap: () => setState(() {
                homeProvider.selectedDate = date;

                final dataProvider = Provider.of<HomeProvider>(context, listen: false);

                final formatedDate =  DateTime.parse(date.toString()).toString();
                final date1 =  changeDateYMD(formatedDate);
                dataProvider.dateSelected = date1;
                dataProvider.fetchHome(context);
                log("this is selected formated date $formatedDate");
      
              }),
              child: Container(
                width: 42,
                margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.orange : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      DateFormat('d').format(date),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                    Text(
                      DateFormat('E').format(date), // Sun, Mon, etc.
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                    if (isSelected)
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Icon(Icons.circle, size: 6, color: Colors.white),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
