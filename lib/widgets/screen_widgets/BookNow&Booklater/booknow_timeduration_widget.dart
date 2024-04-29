import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/Ui_Colors.dart';

class TimeAndDurationWidget extends StatefulWidget {
  TimeAndDurationWidget({Key? key, required this.date}) : super(key: key);

  final String date;

  @override
  _TimeAndDurationWidgetState createState() => _TimeAndDurationWidgetState();
}

class _TimeAndDurationWidgetState extends State<TimeAndDurationWidget> {
  // State variables
  late String formattedTime;
  late String formattedDate;
  List<String> _duration = ['1 hour', '2 hours', '3 hours', '4 hours'];
  String _selectedDuration = '1 hour';

  DateTime? _futureTime;
  DateFormat dateFormat = DateFormat('dd-MM-yyyy h:mm a');
  late DateTime datePassed = dateFormat.parse(widget.date);
  DateTime _timeNow = DateTime.now();

  @override
  void initState() {
    super.initState();

    // Adjust the format as needed

    datePassed = dateFormat.parse(widget.date);
    formattedTime = DateFormat('h:mm a').format(datePassed);
    formattedDate = DateFormat('dd-MM-yyyy').format(datePassed);

    DateTime _timeNow = datePassed;
    _futureTime = calculateFutureTime(_timeNow, 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: background_offwhite,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Select Duration'),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Start time section
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 10),
                    child: Column(
                      children: [
                        Text('Start time'),
                        const SizedBox(height: 2),
                        Text(
                          formattedTime,
                          style: TextStyle(fontWeight: FontWeight.bold),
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
                  decoration: BoxDecoration(
                      color: booking_white,
                      borderRadius: BorderRadius.all(Radius.circular(12))),
                  child: Container(
                    padding: EdgeInsets.only(left: 25, right: 25),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 10, bottom: 10),
                          child: Column(
                            children: [
                              Text('Duration'),
                              const SizedBox(height: 2),
                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _selectedDuration,
                                  onChanged: (newValue) {
                                    setState(() {
                                      _selectedDuration = newValue!;
                                      // Calculate future time
                                      int index =
                                          _duration.indexOf(_selectedDuration);
                                      _futureTime =
                                          calculateFutureTime(_timeNow, index);
                                    });
                                  },
                                  items: _duration.map((duration) {
                                    return DropdownMenuItem<String>(
                                      value: duration,
                                      child: Text(duration),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // End time section
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 10),
                    child: Column(
                      children: [
                        Text('End time'),
                        const SizedBox(height: 2),
                        Text(
                          '${DateFormat('h:mm a').format(_futureTime ?? DateTime.now())}',
                          style: TextStyle(fontWeight: FontWeight.bold),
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
    String durationString = _duration[index];
    int hours = int.parse(durationString.split(' ')[0]);
    Duration duration = Duration(hours: hours);
    DateTime futureTime = timeNow.add(duration);
    return futureTime;
  }
}
