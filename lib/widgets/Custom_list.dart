// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/widgets/screen_widgets/emptywidget.dart';

const space_md = SizedBox(height: 15);
const green_lg = Color(0xFF3E7C0F);

const black_md = Color.fromARGB(255, 0, 0, 0); // Define black color

class BookingListWidget extends StatelessWidget {
  final BookingDetailsApiResponse? bookingDetailsApiResponse;

  const BookingListWidget({Key? key, this.bookingDetailsApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (bookingDetailsApiResponse?.bookingDetails.isEmpty ?? true) {
      // If bookingDetails is empty, show the EmptyWidget
      return EmptyWidget(
        title: Nobookings,
        image: Image.asset(
          'assets/images/nobookingimg.png',), // Provide actual path
      );
    } else {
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
                          // tileColor: Colors.white,
                          contentPadding: const EdgeInsets.fromLTRB(10, 5, 5,
                              11),
                          title: Text(bookingDetailsApiResponse
                              ?.bookingDetails[index].parkingLotName ?? "",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: black_md,
                            ),
                          ),
                          subtitle: Text(bookingDetailsApiResponse
                              ?.bookingDetails[index].locationName ??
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
                              (bookingDetailsApiResponse
                                  ?.bookingDetails[index].startDate ??
                                  "") +
                                  (' - '),
                              style:
                              const TextStyle(color: green_lg, fontSize: 12)),
                          Text(
                              bookingDetailsApiResponse
                                  ?.bookingDetails[index].endDate ??
                                  "",
                              style:
                              const TextStyle(color: green_lg, fontSize: 12)),
                        ],
                      ),
                    ),
                    const Positioned(
                        top: 25,
                        right: 130,
                        child: Text(
                          slotNo,
                        )),
                    Positioned(
                      bottom: 7,
                      right: 12,
                      child: SizedBox(
                        width: 90, // Set the width of the container
                        height: 90, // Set the height of the container
                        child: Center(
                          child: IconButton(
                            icon: Image.asset(
                              "assets/images/bb_btn_icon.png",
                              width: 90,
                              height: 90,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
        itemCount: bookingDetailsApiResponse?.bookingDetails.length,
      );
    }
  }
}
