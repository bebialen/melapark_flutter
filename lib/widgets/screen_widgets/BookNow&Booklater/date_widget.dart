import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/notification.dart';

class DateWidget extends StatefulWidget {
  DateWidget({Key? key, required this.date,required this.isSelected}) : super(key: key);
  final String date;
  final bool isSelected;

  @override
  _DateWidgetState createState() => _DateWidgetState();
}

class _DateWidgetState extends State<DateWidget> {
  late String formattedMonth;
  late String formattedDay;
  late String formattedDate;
  late DateTime dateTime;

  @override
  void initState() {
    super.initState();
    // Specify the date format to parse the date string
    DateFormat dateFormat = DateFormat('dd-MM-yyyy'); // Adjust the format as needed

    // Convert the date string to a DateTime object
    dateTime = dateFormat.parse(widget.date);

    formattedMonth = DateFormat.MMM().format(dateTime);
    formattedDay = DateFormat.E().format(dateTime);
    formattedDate = DateFormat.d().format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(10.0), // Add padding to the Container
        child: Card(
            color: booking_white,
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(22))),
            child: Container(
              decoration: BoxDecoration(
                  color: booking_white,
                  borderRadius: BorderRadius.all(Radius.circular(22))),
              child: Column(
                children: [
                  Container(
                      width: 60,
                      height: 35,
                      decoration: BoxDecoration(
                          color: widget.isSelected ? booking_green : booking_offgrey,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(22),
                              topRight: Radius.circular(22))),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                          child: Image.asset(
                            'assets/images/date.png',
                            color: booking_white,
                          ),
                      )),
                  SizedBox(
                    height: 4,
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    formattedMonth,
                    style: TextStyle(color:  widget.isSelected ? booking_green : booking_offgrey, fontSize: 15),
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    formattedDate,
                    style: TextStyle(color:  widget.isSelected ? booking_green : booking_offgrey, fontSize: 15),
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  Container(
                    width: 60,
                    height: 30,
                    decoration: BoxDecoration(
                        color: booking_white,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(22),
                            bottomRight: Radius.circular(22))),
                    child: Text(
                      textAlign: TextAlign.center,
                      formattedDay,
                      style: TextStyle(
                        color:  widget.isSelected ? booking_green : booking_offgrey,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            )));
  }
}
