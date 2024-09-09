import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/bookingpage_screen.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/booklater_datetime_widget.dart';
import 'package:winpark/widgets/screen_widgets/BookNow&Booklater/time_picker.dart';
import '../../../core/common_utils.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/text_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
    required this.isExtend,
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
  bool isExtend = false;

  @override
  _TimeAndDurationWidgetState createState() => _TimeAndDurationWidgetState();
}

class _TimeAndDurationWidgetState extends State<TimeAndDurationWidget> {
  // State variables
  late DateTime selectedDate;
  late String formattedTime;
  late String formattedDate;

  DateTime? _futureTime;
  DateTime? _futureTimenow;
  List<String> _unitEnds = [];
  String unitType = '';
  Map<String, String> _unitEndPriceMap = {};
  String _selectedUnitEnd = '';
  bool hideChildren = false;
  bool isExtend = false;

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
            .format(widget.selectedTime ?? DateTime.now().toUtc().toLocal());
      });
    }
  }

  // Callback function to handle new time value from TimeSelector
  // void onTimeChanged(DateTime? newTime) {
  //   if (newTime != null && widget.status == 'booklater') {
  //     setState(() {
  //       // Update selected date with the new time
  //       selectedDate = newTime;
  //       // Update formatted time and date based on new time
  //       formattedTime = DateFormat('h:mm a').format(newTime);
  //       formattedDate = DateFormat('dd-MM-yyyy').format(newTime);
  //       // Calculate future time based on the selected duration
  //       int index = _unitEnds.indexOf(_selectedUnitEnd);
  //       _futureTime = calculateFutureTime(selectedDate, index);
  //     });
  //   } else {
  //     // setState(() {
  //     //   // Update selected date with the new time
  //     //   selectedDate = null;
  //     // });
  //   }
  //}

  onBuild() {
    widget.showTimePicker = widget.status == 'booklater' && !widget.isExtend;
    formattedTime =
        DateFormat('h:mm a').format(widget.selectedTime ?? DateTime.now().toUtc().toLocal());
    formattedDate =
        DateFormat('dd-MM-yyyy').format(widget.selectedTime ?? DateTime.now().toUtc().toLocal());
    print('formattedtime:--------------${formattedTime}');
    int index = _unitEnds.indexOf(_selectedUnitEnd);
    _futureTime = calculateFutureTime(widget.selectedTime ?? DateTime.now().toUtc().toLocal(), index);
    _futureTimenow = calculateFutureTime(DateTime.now().toUtc().toLocal(), index);
    print("futuretime--------${_futureTime}");

  }

  @override
  Widget build(BuildContext context) {
    var currentLocale = Localizations.localeOf(
        context); //Adjusted fontsize according to the language
    onBuild();
    print('timeduration widget-=-=-=-=-=-${_unitEndPriceMap.toString()}');
    print(
        'unitDataList-=-=-=-=-=-=${widget.unitDataList.first.unitPrice.toString()}');
    print(
        'price-=-=-=-=${widget.unitDataList.map((unitData) => unitData.unitEnd).toList()}');
    print("selected time for date time widget in time duration widget ---${widget.selectedTime}");
    print("widget.isextend in time duration widget ---${widget.isExtend}");
    print("widget.showtimepicker in time duration widget ---${widget.showTimePicker}");
    setState(() {
      _unitEndPriceMap = {
        for (var unitData in widget.unitDataList)
          unitData.unitEnd: unitData.unitPrice
      };
      _unitEnds =
          widget.unitDataList.map((unitData) => unitData.unitEnd).toList();
    });
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          DateTimeWidget(
              isExtend: widget.isExtend,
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
                Visibility(
                  visible: !widget.isExtend,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(AppLocalizations.of(context)!.selectDuration),
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.isExtend,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child:
                          Text(AppLocalizations.of(context)!.bookingDuration),
                    ),
                  ),
                ),
                const SizedBox(height: 5),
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
                              Text(
                                AppLocalizations.of(context)!.startTime,
                                style: TextStyle(
                                  fontSize: currentLocale.languageCode == 'ta'
                                      ? 12
                                      : currentLocale.languageCode == 'ml'
                                          ? 12
                                          : currentLocale.languageCode == 'hi'
                                              ? 12.0
                                              : 14.0,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Visibility(
                                visible: !widget.showTimePicker && !widget.isExtend,
                                child: Text(
                                  DateFormat('h:mm a').format(DateTime.now().toUtc().toLocal()),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Visibility(
                                visible: widget.showTimePicker && !widget.isExtend,
                                child: Text(
                                  formattedTime,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Visibility(
                                visible: widget.isExtend && !widget.showTimePicker,
                                child: Text(
                                  formattedTime,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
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
                      color: Theme.of(context).scaffoldBackgroundColor,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardTheme.color,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 5, bottom: 5),
                              child:
                                  Text(AppLocalizations.of(context)!.duration),
                            ),
                            DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                dropdownColor:
                                    Theme.of(context).cardTheme.color,
                                value: _selectedUnitEnd,
                                onChanged: (newValue) {
                                  setState(() {
                                    _selectedUnitEnd = newValue!;
                                    // Calculate future time based on the selected duration
                                    int index =
                                        _unitEnds.indexOf(_selectedUnitEnd);
                                    _futureTime = calculateFutureTime(
                                        widget.selectedTime ?? DateTime.now().toUtc().toLocal(),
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
                                        const SizedBox(width: 5),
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
                              Text(
                                AppLocalizations.of(context)!.endTime,
                                style: TextStyle(
                                  fontSize: currentLocale.languageCode == 'ta'
                                      ? 12
                                      : currentLocale.languageCode == 'ml'
                                          ? 12
                                          : currentLocale.languageCode == 'hi'
                                              ? 12.0
                                              : 14.0,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Visibility(
                                visible: widget.showTimePicker && !widget.isExtend,
                                child: Text(
                                  DateFormat('h:mm a')
                                      .format(_futureTime ?? DateTime.now().toUtc().toLocal()),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Visibility(
                                visible: !widget.showTimePicker && !widget.isExtend,
                                child: Text(
                                  DateFormat('h:mm a')
                                      .format(_futureTimenow ?? DateTime.now().toUtc().toLocal()),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Visibility(
                                visible: widget.isExtend,
                                child: Text(
                                  DateFormat('h:mm a')
                                      .format(_futureTime ?? DateTime.now().toUtc().toLocal()),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                widget.isExtend
                                    ? DateFormat('dd-MM-yyyy').format(_futureTime ?? selectedDate)
                                    :  DateFormat('dd-MM-yyyy').format(_futureTime!),
                              ),
                              // Text(
                              //   DateFormat('dd-MM-yyyy').format(_futureTime!)
                              // ),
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
