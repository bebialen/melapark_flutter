// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

import '../../core/constants/text_constants.dart';
import '../../models/pastbooking_model.dart';

const space_md = SizedBox(height: 15);
const green_lg = Color(0xFF3E7C0F);

const black_md = Color.fromARGB(255, 0, 0, 0); // Define black color

class PastBookingListWidget extends StatelessWidget {
  final PastBookingDetailsApiResponse? pastbookingDetailsApiResponse;

  const PastBookingListWidget({Key? key, this.pastbookingDetailsApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.all(12.0),
          child: Center(
            child: Card(
              child: Stack(
                children: <Widget>[
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: <Widget>[
                      ListTile(
                        contentPadding: const EdgeInsets.fromLTRB(10, 5, 5, 11),
                        title: Text(
                          pastbookingDetailsApiResponse
                              ?.bookings[index].parkingLotName ??
                              "",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: black_md,
                          ),
                        ),
                        subtitle: Text(pastbookingDetailsApiResponse
                            ?.bookings[index].locationName ??
                            ""),
                      ),
                      space_md,
                    ],
                  ),
                  Positioned(
                    bottom: 10,
                    left: 12,
                    child: Row(
                      children: [
                        const Icon(Icons.access_time_filled,
                            size: 12, color: green_lg),
                        const SizedBox(width: 4),
                        Text(
                            (pastbookingDetailsApiResponse
                                ?.bookings[index].startDate ??
                                "") +
                                (' - '),
                            style:
                            const TextStyle(color: green_lg, fontSize: 12)),
                        Text(
                            pastbookingDetailsApiResponse
                                ?.bookings[index].endDate ??
                                "",
                            style:
                            const TextStyle(color: green_lg, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Positioned(
                      top: 25,
                      right: 30,
                      child: Text(
                        slotNo,
                      )),

                ],
              ),
            ),
          ),
        );
      },
      itemCount: pastbookingDetailsApiResponse?.bookings.length,
    );
  }
}
