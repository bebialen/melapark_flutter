import 'package:flutter/material.dart';

import 'date_widget.dart';

class DateTimeWidget extends StatefulWidget {
  DateTimeWidget({Key? key}) : super(key: key);

  @override
  _DateTimeWidgetState createState() => _DateTimeWidgetState();
}

class _DateTimeWidgetState extends State<DateTimeWidget> {
  // Define your state variables here (e.g., DateTime, other properties)

  @override
  Widget build(BuildContext context) {
    // Build and return your widget here
    return Container(
      // Customize your widget layout and behavior
      child: Column(
        children: [
          Container(
              child: Padding(
            padding: EdgeInsets.only(left: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Select date'),
            ),
          )),
          DateWidget(),
        ],
      ),
    );
  }
}
