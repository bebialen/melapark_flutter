import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

class TimeSelector extends StatefulWidget {
  final Function(TimeOfDay) onChanged;
  final TimeOfDay currentTime;

  TimeSelector({required this.onChanged, required this.currentTime});

  @override
  _TimeSelectorState createState() => _TimeSelectorState();
}

class _TimeSelectorState extends State<TimeSelector> {
  late int _selectedHour;
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _selectedHour = widget.currentTime.hour;
    int nextMinute = ((widget.currentTime.minute + 14) / 15).ceil() *
        15; // Round up to the nearest 15-minute interval
    if (nextMinute == 60) {
      _selectedHour =
          (_selectedHour + 1) % 24; // Increment hour if minute is 60
    }
    _scrollController =
        FixedExtentScrollController(initialItem: (_selectedHour - 1) * 4);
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
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Select Start time'),
          ),
        ),
        //  Text(widget.currentTime.toString()),
        Icon(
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
                // setState(() {
                //   _selectedHour = hour;
                // });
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
    bool isSelected = datetime.hour == widget.currentTime.hour &&
        datetime.minute == widget.currentTime.minute;
    Color bg = isSelected ? booking_green : booking_white;
    Color contentColor = isSelected ? booking_white : booking_green;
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

  // Function to format time from hour and minute
}
