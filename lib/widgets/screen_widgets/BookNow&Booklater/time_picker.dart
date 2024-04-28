// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

class TimeSelector extends StatefulWidget {
  final Function(TimeOfDay) onChanged;
  final TimeOfDay currentTime;

  const TimeSelector(
      {super.key, required this.onChanged, required this.currentTime});

  @override
  _TimeSelectorState createState() => _TimeSelectorState();
}

class _TimeSelectorState extends State<TimeSelector> {
  late FixedExtentScrollController _scrollController;
  late TimeOfDay initialSelection;

  @override
  void initState() {
    super.initState();
    initialSelection = getNearestFutureMultipleOfFifteen(widget.currentTime);
    int currentIndex =
        (initialSelection.hour * 4) + (initialSelection.minute ~/ 15);

    _scrollController = FixedExtentScrollController(initialItem: currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    // Get today's date
    DateTime now = DateTime.now();

    // Create a DateTime object for 12:00 AM midnight
    DateTime startTime = DateTime(now.year, now.month, now.day, 0, 0);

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
                int hour = (index ~/ 4) + 1;
                int minute = (index % 4) * 15;
                widget.onChanged(TimeOfDay(
                    hour: dateTimeList[index].hour,
                    minute: dateTimeList[index].minute));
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
    print(widget.currentTime.hour);
    int minute = datetime.minute;
    bool isSelected = datetime.hour == initialSelection.hour &&
        datetime.minute == initialSelection.minute;
    Color bg = isSelected ? booking_green : background_offwhite;
    Color contentColor = isSelected ? background_offwhite : booking_green;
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

  TimeOfDay getNearestFutureMultipleOfFifteen(TimeOfDay timeOfDay) {
    int minute = timeOfDay.minute;
    int roundedMinute = ((minute + 14) ~/ 15) * 15;
    if (roundedMinute == 60) {
      return TimeOfDay(hour: (timeOfDay.hour + 1) % 24, minute: 0);
    } else {
      return TimeOfDay(hour: timeOfDay.hour, minute: roundedMinute);
    }
  }

  // Function to format time from hour and minute
}
