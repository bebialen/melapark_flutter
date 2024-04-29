import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeAndDurationWidget extends StatefulWidget {
  TimeAndDurationWidget({Key? key}) : super(key: key);

  @override
  _TimeAndDurationWidgetState createState() => _TimeAndDurationWidgetState();
}

class _TimeAndDurationWidgetState extends State<TimeAndDurationWidget> {
  // State variables
  late String formattedTime;
  late String formattedDate;
  List<String> _duration = ['1 hour', '2 hours', '3 hours', '4 hours'];
  String _selectedDuration = '1 hour';
  DateTime _timeNow = DateTime.now();
  DateTime? _futureTime;

  @override
  void initState() {
    super.initState();
    // Initialize time and date formats
    formattedTime = DateFormat('h:mm a').format(_timeNow);
    formattedDate = DateFormat('dd-MM-yyyy').format(_timeNow);
    // Calculate initial future time
    _futureTime = calculateFutureTime(_timeNow, 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Select Duration'),
            ),
          ),
          const SizedBox(height: 10,),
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
                  margin: EdgeInsets.only(left: 30, right: 30),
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
