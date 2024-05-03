// ignore_for_file: library_private_types_in_public_api

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/notification.dart';

class TimeSelector extends StatefulWidget {
  final Function(DateTime?) onChanged;
  final DateTime? currentTime;

  const TimeSelector(
      {super.key, required this.onChanged, required this.currentTime});

  @override
  _TimeSelectorState createState() => _TimeSelectorState();
}

class _TimeSelectorState extends State<TimeSelector> {
  late FixedExtentScrollController _scrollController;
  late DateTime? selectedTimeofDay = widget.currentTime;

  @override
  void initState() {
    super.initState();
    if (widget.currentTime != null) {
      selectedTimeofDay = getNearestFutureMultipleOfFifteen(widget.currentTime);
      int currentIndex =
          (selectedTimeofDay!.hour * 4) + (selectedTimeofDay!.minute ~/ 15);
      _scrollController =
          FixedExtentScrollController(initialItem: currentIndex);
    } else {
      selectedTimeofDay = getNearestFutureMultipleOfFifteen(DateTime.now());
      int currentIndex =
          (selectedTimeofDay!.hour * 4) + (selectedTimeofDay!.minute ~/ 15);
      _scrollController =
          FixedExtentScrollController(initialItem: currentIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    DateTime selectedDate = widget.currentTime ?? DateTime.now();
    DateTime startTime =
        DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 0, 0);

    // Create a list to store DateTime objects
    List<DateTime> dateTimeList = [];
    for (int i = 0; i <= 23 * 4 + 3; i++) {
      dateTimeList.add(startTime.add(Duration(minutes: i * 15)));
    }
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Select Start time'),
          ),
        ),
        //  Text(widget.currentTime.toString()),
        const Icon(
          Icons.location_on,
          color: booking_green,
        ),
        SizedBox(
          height: 100,
          child: RotatedBox(
            quarterTurns: 3,
            child: ListWheelScrollView.useDelegate(
              controller: _scrollController,
              physics: const FixedExtentScrollPhysics(),
              itemExtent: 52,
              perspective: 0.00000001,
              squeeze: 1,
              onSelectedItemChanged: (index) {
                if (dateTimeList[index].isAfter(DateTime.now())) {
                  int hour = dateTimeList[index].hour;
                  int minute = dateTimeList[index].minute;
                  setState(() {
                    selectedTimeofDay =
                        getNearestFutureMultipleOfFifteen(dateTimeList[index]);

                  });
                  widget.onChanged(dateTimeList[index]);
                  print(('print widget.onChanged  ${selectedTimeofDay}'));


                } else {
                  setState(() {
                    selectedTimeofDay = null;
                    widget.onChanged(null);
                  });
                }
              },
              childDelegate: ListWheelChildBuilderDelegate(
                builder: (BuildContext context, int index) {
                  return RotatedBox(
                    quarterTurns: -3,
                    child: Container(
                      alignment: Alignment.center,
                      child: Column(
                        children: [_renderDateTime(dateTimeList[index])],
                      ),
                    ),
                  );
                },
                childCount: dateTimeList
                    .length, // Total number of 15-minute intervals in 24 hours
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _renderDateTime(DateTime datetime) {
    int minute = datetime.minute;
    bool isSelected = selectedTimeofDay != null &&
        datetime.hour == selectedTimeofDay!.hour &&
        datetime.minute == selectedTimeofDay!.minute;
    bool isFutureTime = datetime.isAfter(DateTime.now());
    Color bg = isSelected ? booking_green : background_offwhite;
    Color contentColor = isSelected
        ? background_offwhite
        : isFutureTime
            ? booking_green
            : booking_grey;
    if (minute == 0) {
      return Container(
        width: 52,
        height: 54,
        padding: const EdgeInsets.only(top: 8, bottom: 2, left: 4, right: 4),
        decoration: BoxDecoration(color: bg),
        child: Column(
          children: [
            Container(
              width: 2,
              height: 16,
              decoration: BoxDecoration(color: contentColor),
            ),
            Container(
              margin: const EdgeInsets.only(top: 8),
              child: Text(DateFormat('hh a').format(datetime),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: contentColor)),
            ),
          ],
        ),
      );
    } else {
      return Container(
        width: 52,
        height: 54,
        padding: const EdgeInsets.only(top: 8, bottom: 8, left: 4, right: 4),
        decoration: BoxDecoration(color: bg),
        child: Column(
          children: [
            Container(
              width: 2,
              height: 8,
              decoration: BoxDecoration(color: contentColor),
            )
          ],
        ),
      );
    }
  }

  DateTime getNearestFutureMultipleOfFifteen(DateTime? timeOfDay) {
    int minute = timeOfDay!.minute;
    int roundedMinute = ((minute + 14) ~/ 15) * 15;

    // Create a new DateTime object with the rounded minute
    DateTime roundedDateTime = DateTime(timeOfDay.year, timeOfDay.month,
        timeOfDay.day, timeOfDay.hour, roundedMinute);

    // If the rounded minute is 60, adjust the DateTime object accordingly
    if (roundedMinute == 60) {
      roundedDateTime = roundedDateTime.add(Duration(hours: 1));
      roundedDateTime = DateTime(roundedDateTime.year, roundedDateTime.month,
          roundedDateTime.day, roundedDateTime.hour, 0);
    }

    return roundedDateTime;
  }

  // Function to format time from hour and minute
}
