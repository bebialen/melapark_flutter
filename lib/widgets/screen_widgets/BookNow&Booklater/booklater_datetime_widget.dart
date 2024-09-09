import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/bookingpage_screen.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/time_picker.dart';

import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/text_constants.dart';
import '../../../core/constants/text_constants.dart';
import '../../../core/constants/text_constants.dart';
import '../../../core/constants/text_constants.dart';
import 'booknow_timeduration_widget.dart';
import 'date_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DateTimeWidget extends StatefulWidget {
  DateTimeWidget(
      {Key? key,
        required this.isExtend,
        required this.onChanged,
        required this.selectedTime,
        required this.onDateChanged,
        required this.unitDataList,
        required this.onUnitPriceSelected,
        required this.status})
      : super(key: key);

  final Function(DateTime?) onChanged;
  final Function(DateTime?) onDateChanged;
  final DateTime? selectedTime;
  final List<UnitData> unitDataList;
  final Function(String) onUnitPriceSelected;
  final bool isExtend;
  final String status;
  bool showDateWidget = false;

  @override
  _DateTimeWidgetState createState() => _DateTimeWidgetState();
}

class _DateTimeWidgetState extends State<DateTimeWidget> {
  // State variables
  int selectedIndex = 0;
  late DateTime selectedDate;
  String? selectedUnitPrice;
  late DateTime today;
  late DateTime tomorrow;



  @override
  void initState() {
    super.initState();
    widget.showDateWidget = widget.status == 'booklater';
    print('selectedUnitprice: ${widget.unitDataList[0]?.unitPrice}');
    if (widget.unitDataList.isNotEmpty) {
      print('selectedUnitprice: ${widget.unitDataList[0]?.unitPrice}');
      selectedUnitPrice = widget.unitDataList[0]?.unitPrice;
    } else {
      print('unitDataList is empty');
      // Handle the case when unitDataList is empty
      selectedUnitPrice = null;
    }

  }

  @override
  Widget build(BuildContext context) {
    // Define list of dates and format



  if(widget.isExtend){
    DateTime endOfDay = DateTime(
      widget.selectedTime!.year,
      widget.selectedTime!.month,
      widget.selectedTime!.day,
      23,
      59,
      0,
    );
      if(widget.selectedTime!.isAfter(endOfDay)|| widget.selectedTime!.isAtSameMomentAs(endOfDay)) {
        today = widget.selectedTime!.add(const Duration(days: 1));
        tomorrow = today.add(const Duration(days: 1));
      }
    today = widget.selectedTime!;
    tomorrow = today.add(const Duration(days: 1));
  }else{
      today = DateTime.now().toUtc().toLocal();
      tomorrow = today.add(const Duration(days: 1));
    }

    DateTime dayAfterTomorrow = tomorrow.add(const Duration(days: 1));
    List<DateTime> dateList = widget.isExtend ? [today] : [today, tomorrow];
    final String selectedDateText = widget.isExtend ? AppLocalizations.of(context)!.bookingDate : AppLocalizations.of(context)!.selectDate;

    DateFormat dateFormat =
        DateFormat('dd-MM-yyyy h:mm a'); // Choose your preferred date format
    //List<String> formattedDates =
    // dateList.map((date) => dateFormat.format(date)).toList();

    // Build and return your widget

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Visibility(
        visible: widget.status == 'booklater',
        child: Column(
          children: [
            Visibility(
              visible: !widget.isExtend,
              child:  Padding(
                padding: EdgeInsets.only(left: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(AppLocalizations.of(context)!.selectDate),
                ),
              ),
            ),
            Visibility(
              visible: widget.isExtend,
              child:  Padding(
                padding: EdgeInsets.only(left: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(AppLocalizations.of(context)!.bookingDate),
                ),
              ),
            ),
            // Horizontal list of dates
            Container(
              height: 150,
              width: 200,
              alignment: Alignment.center,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dateList.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                        selectedDate = dateList[selectedIndex];
                      });
                      widget.onDateChanged(dateList[selectedIndex]);
                      print('selectedDate in DateTimeWidget ${selectedDate}');
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: DateWidget(
                        date: dateFormat.format(dateList[index]),
                        isSelected: index == selectedIndex,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Time and Duration Widget
          ],
        ),
      ),
    );
  }
}
