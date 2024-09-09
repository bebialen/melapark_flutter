import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/notification.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DateWidget extends StatefulWidget {
  DateWidget({Key? key, required this.date, required this.isSelected})
      : super(key: key);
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
    DateFormat dateFormat =
        DateFormat('dd-MM-yyyy'); // Adjust the format as needed

    // Convert the date string to a DateTime object
    dateTime = dateFormat.parse(widget.date);

    formattedMonth = DateFormat.MMM().format(dateTime);
    formattedDay = DateFormat.E().format(dateTime);
    formattedDate = DateFormat.d().format(dateTime);
    print("date selected in date widget -------${formattedDate}");
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: EdgeInsets.all(10.0), // Add padding to the Container
        child: Card(
            color: Theme.of(context).cardTheme.color,
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            child: Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.all(Radius.circular(20))),
              child: Column(
                children: [
                  Container(
                      width: 60,
                      height: 40,
                      decoration: BoxDecoration(
                          color: widget.isSelected
                              ? booking_green
                              : booking_offgrey,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(18),
                              topRight: Radius.circular(18))),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Image.asset(
                          'assets/images/date.png',
                          color: Theme.of(context).scaffoldBackgroundColor,
                        ),
                      )),
                  SizedBox(
                    height: 4,
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    formattedMonth,
                    style: TextStyle(
                        color:
                            widget.isSelected ? booking_green : booking_offgrey,
                        fontSize: 15),
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    formattedDate,
                    style: TextStyle(
                        color:
                            widget.isSelected ? booking_green : booking_offgrey,
                        fontSize: 15),
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  Container(
                    child: Text(
                      textAlign: TextAlign.center,
                      formattedDay,
                      style: TextStyle(
                        color:
                            widget.isSelected ? booking_green : booking_offgrey,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            )));
  }
}
