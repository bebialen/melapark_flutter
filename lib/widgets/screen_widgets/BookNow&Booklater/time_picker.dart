// ignore_for_file: library_private_types_in_public_api

import 'dart:ui';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/widgets/notification.dart';

import '../../../core/common_utils.dart';
import '../../../core/constants/text_constants.dart';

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
      selectedTimeofDay = getNearestFutureMultipleOfFifteen(DateTime.now().toUtc().toLocal());
      int currentIndex =
          (selectedTimeofDay!.hour * 4) + (selectedTimeofDay!.minute ~/ 15);
      _scrollController =
          FixedExtentScrollController(initialItem: currentIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    DateTime selectedDate = widget.currentTime ?? DateTime.now().toUtc().toLocal();
    DateTime startTime = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 0, 0);

    // Create a list to store DateTime objects
    List<DateTime> dateTimeList = [];
    for (int i = 0; i <= 23 * 4 + 3; i++) {
      dateTimeList.add(startTime.add(Duration(minutes: i * 15)));
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth * 0.95; // Adjust width as needed

        return Container(
          width: width,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(AppLocalizations.of(context)!.selectStartTime),
                ),
              ),
              const Icon(
                Icons.location_on,
                color: booking_green,
              ),
              SizedBox(
                height: 80,
                child: RotatedBox(
                  quarterTurns: 3,
                  child: ListWheelScrollView.useDelegate(
                    controller: _scrollController,
                    physics: const FixedExtentScrollPhysics(),
                    itemExtent: 52,
                    perspective: 0.00000001,
                    squeeze: 1,
                    onSelectedItemChanged: (index) {
                      setState(() {
                        selectedTimeofDay =
                            getNearestFutureMultipleOfFifteen(dateTimeList[index]);
                      });
                      widget.onChanged(dateTimeList[index]);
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
                      childCount: dateTimeList.length,
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _renderDateTime(DateTime datetime) {
    int minute = datetime.minute;
    bool isSelected = selectedTimeofDay != null &&
        datetime.hour == selectedTimeofDay!.hour &&
        datetime.minute == selectedTimeofDay!.minute;
    bool isFutureTime = datetime.isAfter(DateTime.now().toUtc().toLocal());
    Color bg = isSelected ? booking_green : Theme.of(context).scaffoldBackgroundColor;
    Color contentColor = isSelected
        ? Theme.of(context).scaffoldBackgroundColor
        : isFutureTime
            ? booking_green
            : booking_grey;
    if (minute == 0) {
      return Container(
        width: 52,
        padding: const EdgeInsets.only(top: 8, bottom: 2, left: 4, right: 4),
        decoration: BoxDecoration(color: isSelected ? booking_green : Theme.of(context).scaffoldBackgroundColor),
        child: Column(
          children: [
            Container(
              width: 2,
              height: 16,
              decoration: BoxDecoration(color: isSelected
                  ? booking_white
                  : isFutureTime
                  ? booking_green
                  : booking_grey),
            ),
            Container(
              margin: const EdgeInsets.only(top: 8),
              child: Text(DateFormat('hh a').format(datetime),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color:  isSelected
                          ? booking_white
                          : isFutureTime
                          ? booking_green
                          : booking_grey)),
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


}
