import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/bookingpage_screen.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/booklater_datetime_widget.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/time_picker.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/text_constants.dart';

class TimeAndDurationWidget extends StatefulWidget {
  TimeAndDurationWidget({
    Key? key,
    required this.onDateChanged,
    required this.status,
    required this.unitDataList,
    required this.onUnitPriceSelected,
    required this.onTimeChanged,
    required this.showDurationView,
    required this.onDurationChanged,
    this.selectedTime,
  }) : super(key: key);

  final Function(DateTime?) onDateChanged;
  final String status;
  final List<UnitData> unitDataList;
  final Function(String) onUnitPriceSelected;
  final Function(String, String) onDurationChanged;
  final bool showDurationView;

  final Function(DateTime?) onTimeChanged;
  final DateTime? selectedTime;
  bool showTimePicker = false;

  @override
  _TimeAndDurationWidgetState createState() => _TimeAndDurationWidgetState();
}

class _TimeAndDurationWidgetState extends State<TimeAndDurationWidget> {
  // State variables
  late DateTime selectedDate;
  late String formattedTime;
  late String formattedDate;

  DateTime? _futureTime;
  List<String> _unitEnds = [];
  String unitType = '';
  Map<String, String> _unitEndPriceMap = {};
  String _selectedUnitEnd = '';
  bool hideChildren = false;

  @override
  void initState() {
    super.initState();

    _unitEnds =
        widget.unitDataList.map((unitData) => unitData.unitEnd).toList();

    _unitEndPriceMap = {
      for (var unitData in widget.unitDataList)
        unitData.unitEnd: unitData.unitPrice
    };

    // Set the initial _selectedUnitEnd
    if (_unitEnds.isNotEmpty) {
      _selectedUnitEnd = _unitEnds.first;
    }

    unitType = widget.unitDataList.isNotEmpty
        ? widget.unitDataList.first.unitType
        : '';
  }

  @override
  void didUpdateWidget(covariant TimeAndDurationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTime != oldWidget.selectedTime) {
      setState(() {
        formattedDate = DateFormat('dd-MM-yyyy')
            .format(widget.selectedTime ?? DateTime.now());
      });
    }
  }

  // Callback function to handle new time value from TimeSelector
  void onTimeChanged(DateTime? newTime) {
    if (newTime != null && widget.status == 'booklater') {
      setState(() {
        // Update selected date with the new time
        selectedDate = newTime;
        // Update formatted time and date based on new time
        formattedTime = DateFormat('h:mm a').format(newTime);
        formattedDate = DateFormat('dd-MM-yyyy').format(newTime);
        // Calculate future time based on the selected duration
        int index = _unitEnds.indexOf(_selectedUnitEnd);
        _futureTime = calculateFutureTime(selectedDate, index);
      });
    } else {
      // setState(() {
      //   // Update selected date with the new time
      //   selectedDate = null;
      // });
    }
  }

  onBuild() {
    widget.showTimePicker = widget.status == 'booklater';
    formattedTime =
        DateFormat('h:mm a').format(widget.selectedTime ?? DateTime.now());
    formattedDate =
        DateFormat('dd-MM-yyyy').format(widget.selectedTime ?? DateTime.now());
    int index = _unitEnds.indexOf(_selectedUnitEnd);
    _futureTime =
        calculateFutureTime(widget.selectedTime ?? DateTime.now(), index);
  }

  @override
  Widget build(BuildContext context) {
    onBuild();
    return Container(
      color: background_offwhite,
      child: Column(
        children: [
          DateTimeWidget(
              status: widget.status,
              onChanged: widget.onTimeChanged,
              selectedTime: widget.selectedTime,
              onDateChanged: widget.onDateChanged,
              unitDataList: widget.unitDataList,
              onUnitPriceSelected: widget.onUnitPriceSelected),
          if (widget.showTimePicker)
            TimeSelector(
              onChanged: widget.onTimeChanged,
              currentTime: widget.selectedTime,
            ),
          Visibility(
            visible: widget.showDurationView,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: const Text(selectDuration),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Start time section
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Column(
                            children: [
                              const Text(startTime),
                              const SizedBox(height: 2),
                              Text(
                                formattedTime,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(formattedDate),
                            ],
                          ),
                        ),
                      ],
                    ),
                    // Duration section
                    Card(
                      color: booking_white,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        decoration: BoxDecoration(
                          color: booking_white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 10, bottom: 10),
                              child: const Text(duration),
                            ),
                            DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _selectedUnitEnd,
                                onChanged: (newValue) {
                                  setState(() {
                                    _selectedUnitEnd = newValue!;
                                    // Calculate future time based on the selected duration
                                    int index =
                                        _unitEnds.indexOf(_selectedUnitEnd);
                                    _futureTime = calculateFutureTime(
                                        widget.selectedTime ?? DateTime.now(),
                                        index);

                                    String? unitPrice =
                                        _unitEndPriceMap[_selectedUnitEnd];
                                    widget.onUnitPriceSelected(unitPrice ?? '');

                                  });
                                  widget.onDurationChanged(
                                      _selectedUnitEnd, unitType);
                                },
                                items: _unitEnds.map((unitEnd) {
                                  return DropdownMenuItem<String>(
                                    value: unitEnd,
                                    child: Row(
                                      children: [
                                        Text(unitEnd),
                                        const SizedBox(width: 10),
                                        Text(unitType),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // End time section
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Column(
                            children: [
                              const Text(endTime),
                              const SizedBox(height: 2),
                              Text(
                                DateFormat('h:mm a')
                                    .format(_futureTime ?? DateTime.now()),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(formattedDate),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Calculate future time based on current time and duration index
  DateTime calculateFutureTime(DateTime timeNow, int index) {
    if (_unitEnds.isNotEmpty && index < _unitEnds.length) {
      int hours = int.parse(_unitEnds[index].split(' ')[0]);
      print('hours : ${hours}');
      return timeNow.add(Duration(hours: hours));
    } else {
      return timeNow;
    }
  }
}
