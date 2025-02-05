import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TicketSlotWidget extends StatelessWidget {
  final String startDate;
  final String duration;
  final String endDate;
  final String parkinglotName;
  final String parkingNumber;
  final bool isExtend;

  TicketSlotWidget({
    required this.startDate,
    required this.duration,
    required this.endDate,
    required this.parkinglotName,
    required this.parkingNumber,
    required this.isExtend,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              green_dark,
              green_light,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 4.0,left: 4.0), // Padding around each text
                    child: Text(
                      startDate.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: booking_white,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 4.0,left: 4.0), // Padding around each text
                    child: Text(
                      '${AppLocalizations.of(context)!.
                      dur} $duration ${AppLocalizations.of(context)!.
                      hrs}',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: booking_white,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 4.0,left: 4.0), // Padding around each text
                    child: Text(
                      endDate,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: booking_white,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          splitName(parkinglotName,20).join('\n'), // Join the list items with newline character
                          softWrap: true,
                          maxLines: 3,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: booking_white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            bottom: 4.0,right: 4.0), // Padding around each text
                        child: Text(
                          parkingNumber,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: booking_white,
                          ),
                        ),
                      ),
                      Image.asset(
                        'assets/images/location-pin.png',
                        height: 50,
                        width: 60,
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


List<String> splitName(String name,length) {
  List<String> lines = [];
  while (name.length > length) {
    lines.add(name.substring(0, length));
    name = name.substring(length);
  }
  lines.add(name);
  return lines;
}

