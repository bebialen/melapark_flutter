
import 'package:flutter/material.dart';

import '../../core/constants/Ui_Colors.dart';
import '../../core/constants/text_constants.dart';
import '../../models/pastbooking_model.dart';
import 'emptywidget.dart';

const space_md = SizedBox(height: 15);
const green_lg = Color(0xFF3E7C0F);

const black_md = Color.fromARGB(255, 0, 0, 0); // Define black color

class PastBookingListWidget extends StatelessWidget {
  final PastBookingDetailsApiResponse? pastbookingDetailsApiResponse;

  const PastBookingListWidget({Key? key, this.pastbookingDetailsApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (pastbookingDetailsApiResponse?.bookings.isEmpty ?? true) {
      // If bookingDetails is empty, show the EmptyWidget
      return EmptyWidget(
        title: Nobookings,
        image: Image.asset('assets/images/nobookingimg.png',), // Provide actual path
      );
    } else {
      return ListView.builder(
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.all(11.0),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(12),
              // Example: 12 as the radius value
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.23),
                  // Set shadow color to RGBA(0,0,0,0.23)
                  offset: Offset(0, 0),
                  // Set the offset of the shadow
                  blurRadius: 2.0,
                  // Set the blur radius of the shadow
                  spreadRadius: 0, // Set the spread radius of the shadow
                ),
              ],
            ),

            child: Center(
              child: Stack(
                children: <Widget>[
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: <Widget>[
                      ListTile(
                        //tileColor: Colors.white,
                        contentPadding: const EdgeInsets.fromLTRB(10, 5, 5, 11),
                        title: Text(
                          pastbookingDetailsApiResponse
                              ?.bookings[index].parkingLotName ??
                              "",
                          style: const TextStyle(
                            fontFamily: 'Serguo UI',
                            fontWeight: FontWeight.bold,
                            color: dimblack,
                          ),
                        ),
                        subtitle: Text(pastbookingDetailsApiResponse
                            ?.bookings[index].locationName ??
                            "", style: const TextStyle(
                          fontFamily: 'Segoe UI',
                          //       fontWeight: FontWeight.bold,
                          color: dimblack,
                        ),),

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
          );
        },
        itemCount: pastbookingDetailsApiResponse?.bookings.length,
      );
    }
  }
}
