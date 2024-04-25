import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

class DateWidget extends StatefulWidget {
  DateWidget({Key? key}) : super(key: key);

  @override
  _DateWidgetState createState() => _DateWidgetState();
}

class _DateWidgetState extends State<DateWidget> {
  late String formattedMonth;
  late String formattedDay;
  late String formattedDate;

  @override
  void initState() {
    super.initState();
    formattedMonth = DateFormat.MMM().format(DateTime.now());
    formattedDay = DateFormat.E().format(DateTime.now());
    formattedDate = DateFormat.d().format(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.0), // Add padding to the Container
      child: Card(
          color: booking_white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(color: booking_white, width: 1.0)),
          child: Column(

            children: [
              Container(
                color: booking_green,
                margin: EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  children: [
                    Container(
                      color: booking_green,
                      child: (Icon(
                        Icons.date_range,
                        color: booking_white,
                      )),
                    ),
                    Container(
                      color: booking_white,
                      child: Column(
                        children: [
                          Text(
                            formattedMonth,
                            style: TextStyle(
                              color: booking_green, // Set text color to black
                              fontSize: 16.0, // Set font size for visibility
                            ),
                          ),
                          SizedBox(
                              width:
                                  8.0), // Add spacing between the Icon and Text
                          Text(
                            formattedDate,
                            style: TextStyle(
                              color: booking_green, // Set text color to black
                              fontSize: 16.0, // Set font size for visibility
                            ),
                          ),
                          SizedBox(
                              width:
                                  8.0), // Add spacing between the Icon and Text
                          Text(
                            formattedDay,
                            style: TextStyle(
                              color: booking_green, // Set text color to black
                              fontSize: 16.0, // Set font size for visibility
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
