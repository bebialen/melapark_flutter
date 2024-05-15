import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

class TicketSlotWidget extends StatelessWidget {
  final String startDate;
  final String duration;
  final String endDate;
  final String parkinglotName;
  final String parkingNumber;

  TicketSlotWidget({
    required this.startDate,
    required this.duration,
    required this.endDate,
    required this.parkinglotName,
    required this.parkingNumber,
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
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 4.0), // Padding around each text
                    child: Text(
                      startDate,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: booking_white,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 4.0), // Padding around each text
                    child: Text(
                      'Duration: $duration',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: booking_white,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 4.0), // Padding around each text
                    child: Text(
                      endDate,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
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
                          parkinglotName.split(' ').join('\n'),
                          softWrap: true,
                          maxLines: 3,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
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
                            bottom: 4.0), // Padding around each text
                        child: Text(
                          parkingNumber,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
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
String splitString(String input, int maxLength) {
  // Regular expression to match words with length less than or equal to maxLength
  RegExp exp = RegExp('.{1,$maxLength}(\\s+|\$)');
  // Match the regular expression against the input string
  Iterable<Match> matches = exp.allMatches(input);
  // Join the matched substrings with newline characters
  return matches.map((match) => match.group(0)!).join('\n');
}