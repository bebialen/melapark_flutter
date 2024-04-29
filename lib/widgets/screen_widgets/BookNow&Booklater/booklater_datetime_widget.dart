import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/time_picker.dart';

import '../../../core/constants/Ui_Colors.dart';
import 'booknow_timeduration_widget.dart';
import 'date_widget.dart';

class DateTimeWidget extends StatefulWidget {
  final Function(DateTime?) onChanged;
  final Function(DateTime?) onDateChanged;
  final DateTime? selectedTime;

  const DateTimeWidget(
      {super.key,
      required this.onChanged,
      required this.selectedTime,
      required this.onDateChanged});
  @override
  _DateTimeWidgetState createState() => _DateTimeWidgetState();
}

class _DateTimeWidgetState extends State<DateTimeWidget> {
  // State variables
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Define list of dates and format
    DateTime today = DateTime.now();
    DateTime tomorrow = today.add(const Duration(days: 1));
    DateTime dayAfterTomorrow = tomorrow.add(const Duration(days: 1));
    List<DateTime> dateList = [today, tomorrow];

    DateFormat dateFormat =
        DateFormat('dd-MM-yyyy h:mm a'); // Choose your preferred date format
    List<String> formattedDates =
        dateList.map((date) => dateFormat.format(date)).toList();

    // Build and return your widget
    return Container(
      color: background_offwhite,
      child: Column(
        children: [
          // Date selection text
          const Padding(
            padding: EdgeInsets.only(left: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Select date'),
            ),
          ),
          // Horizontal list of dates
          Container(
            height: 150,
            width: 200,
            alignment: Alignment.center,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: formattedDates.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                      widget.onDateChanged(dateList[selectedIndex]);
                      print('Selected date: ${formattedDates[selectedIndex]}');
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: DateWidget(
                      date: formattedDates[index],
                      isSelected: index == selectedIndex,
                    ),
                  ),
                );
              },
            ),
          ),
          TimeSelector(
            onChanged: widget.onChanged,
            currentTime: widget.selectedTime,
          ),
          // Time and Duration Widget
          widget.selectedTime == null
              ? SizedBox()
              : TimeAndDurationWidget(date: formattedDates[selectedIndex]),
        ],
      ),
    );
  }
}
