import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/bookingpage_screen.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/booklater_datetime_widget.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/time_picker.dart';
import '../../../core/constants/Ui_Colors.dart';

class TimeAndDurationWidget extends StatefulWidget {
  TimeAndDurationWidget({
    Key? key,
    required this.onDateChanged,
    required this.status,
    required this.initialDate,
    required this.unitDataList,required this.onUnitPriceSelected,
  }) : super(key: key);

  final Function(DateTime?) onDateChanged;
  final String status;
  final DateTime initialDate;
  final List<UnitData> unitDataList;
  final Function(String) onUnitPriceSelected;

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
  String unitType='';
  Map<String, String> _unitEndPriceMap = {};
  String _selectedUnitEnd ='';


  @override
  void initState() {
    super.initState();
    // Initialize state variables with initial date
    selectedDate = widget.initialDate;
    formattedTime = DateFormat('h:mm a').format(selectedDate);
    formattedDate = DateFormat('dd-MM-yyyy').format(selectedDate);
    // Calculate future time
    _unitEnds = widget.unitDataList.map((unitData) => unitData.unitEnd).toList();
    _futureTime = calculateFutureTime(selectedDate, 0);

    _unitEndPriceMap = {
      for (var unitData in widget.unitDataList) unitData.unitEnd: unitData.unitPrice
    };

    // Set the initial _selectedUnitEnd
    if (_unitEnds.isNotEmpty) {
      _selectedUnitEnd = _unitEnds.first;
    }

    unitType = widget.unitDataList.isNotEmpty ? widget.unitDataList.first.unitType : '';
  }


  @override
  void didUpdateWidget(covariant TimeAndDurationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if(widget.initialDate != oldWidget.initialDate){
      setState(() {
        formattedDate = DateFormat('dd-MM-yyyy').format(widget.initialDate);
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

        // Print statements for debugging
        print('Date changed in TimeAndDurationWidget: ${selectedDate}');
        print('Formatted date updated to: ${formattedDate}');

        // Notify DateTimeWidget about the date change
        widget.onDateChanged(selectedDate);

        // Calculate future time based on the selected duration
        int index = _unitEnds.indexOf(_selectedUnitEnd);
        _futureTime = calculateFutureTime(selectedDate, index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: background_offwhite,
      child: Column(
        children: [
          // TimeSelector for 'booklater' status
          if (widget.status == 'booklater')
            TimeSelector(
              onChanged: onTimeChanged,
              currentTime: selectedDate,
            ),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Select Duration'),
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
                        const Text('Start time'),
                        const SizedBox(height: 2),
                        Text(
                          formattedTime,
                          style: const TextStyle(fontWeight: FontWeight.bold),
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
                color: Colors.white,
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
                        child: Text('Duration'),
                      ),
                      DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedUnitEnd,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedUnitEnd = newValue!;
                              // Calculate future time based on the selected duration
                              int index = _unitEnds.indexOf(_selectedUnitEnd);
                              _futureTime = calculateFutureTime(selectedDate, index);

                              String? unitPrice = _unitEndPriceMap[_selectedUnitEnd];
                              print('unitPrice---------- ${unitPrice}');
                              print('selectedUnitEnd---------- ${_selectedUnitEnd}');
                              widget.onUnitPriceSelected(unitPrice ?? '');
                            });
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
                        const Text('End time'),
                        const SizedBox(height: 2),
                        Text(
                          DateFormat('h:mm a').format(_futureTime ?? DateTime.now()),
                          style: const TextStyle(fontWeight: FontWeight.bold),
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
    );
  }

  // Calculate future time based on current time and duration index
  DateTime calculateFutureTime(DateTime timeNow, int index) {
    if (_unitEnds.isNotEmpty && index < _unitEnds.length) {
      int hours = int.parse(_unitEnds[index].split(' ')[0]);
      print('hours : ${hours}');
      return timeNow.add(Duration(hours: hours));
    } else {
      print('hours : else${_unitEnds}');
      // Return a default value or handle the error case appropriately
      return timeNow;
    }
  }
}