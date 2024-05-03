import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/bookingpage_screen.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/time_picker.dart';

import '../../../core/constants/Ui_Colors.dart';
import 'booknow_timeduration_widget.dart';
import 'date_widget.dart';

class DateTimeWidget extends StatefulWidget {
  final Function(DateTime?) onChanged;
  final Function(DateTime?) onDateChanged;
  final DateTime? selectedTime;
  final List<UnitData> unitDataList;
  final Function(String) onUnitPriceSelected;

  const DateTimeWidget(
      {super.key,
      required this.onChanged,
      required this.selectedTime,
      required this.onDateChanged, required this.unitDataList,required this.onUnitPriceSelected});
  @override
  _DateTimeWidgetState createState() => _DateTimeWidgetState();
}

class _DateTimeWidgetState extends State<DateTimeWidget> {
  // State variables
  int selectedIndex = 0;
  late DateTime selectedDate;
  String? selectedUnitPrice;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.selectedTime ?? DateTime.now();
    selectedUnitPrice = widget.unitDataList[0].unitPrice;
  }

  @override
  Widget build(BuildContext context) {
    // Define list of dates and format
    DateTime today = DateTime.now();
    DateTime tomorrow = today.add(const Duration(days: 1));
    DateTime dayAfterTomorrow = tomorrow.add(const Duration(days: 1));
    List<DateTime> dateList = [today, tomorrow];

    DateFormat dateFormat =
        DateFormat('dd-MM-yyyy h:mm a'); // Choose your preferred date format
    //List<String> formattedDates =
       // dateList.map((date) => dateFormat.format(date)).toList();

    // Build and return your widget
    return Container(
      color: background_offwhite,
      child: Column(
        children: [
          // Date selection text
          const Padding(
            padding: EdgeInsets.only(left: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Select date'),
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
                    widget.onDateChanged(selectedDate);
                    print('Selected date: ${selectedDate}');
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

          TimeAndDurationWidget(
            status: 'booklater',
            onDateChanged: widget.onDateChanged, // Pass the callback function directly
            initialDate: selectedDate, unitDataList: widget.unitDataList, onUnitPriceSelected: (unitPrice){
              setState(() {
                selectedUnitPrice = unitPrice;
              });
              print('selectedUnit price in booklater: ${selectedUnitPrice}');
          },
          ),

        ],
      ),
    );
  }
}
