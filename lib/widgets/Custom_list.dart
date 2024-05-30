// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/widgets/screen_widgets/emptywidget.dart';

import '../core/constants/router_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const space_md = SizedBox(height: 15);


class BookingListWidget extends StatelessWidget {
  final BookingDetailsApiResponse? bookingDetailsApiResponse;

  const BookingListWidget({Key? key, this.bookingDetailsApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (bookingDetailsApiResponse?.bookingDetails.isEmpty ?? true) {
      // If bookingDetails is empty, show the EmptyWidget
      return EmptyWidget(
        title: AppLocalizations.of(context)!.nobookings,
        image: Image.asset(
          'assets/images/nobookingimg.png',height: 90,), // Provide actual path
      );
    } else {
      return ListView.builder(
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return Container(
            // decoration: BoxDecoration(color: Theme.of(context).cardTheme.color),
            margin: const EdgeInsets.all(12.0),
            child: Center(
              child: Card(
                color: Theme.of(context).cardTheme.color,
                child: Stack(
                  children: <Widget>[
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      children: <Widget>[
                        ListTile(
                          onTap: (){
                            String? bookingid=bookingDetailsApiResponse
                                ?.bookingDetails[index].bookingId;
                            context.pushNamed(RouterPath.ticketPage,
                                queryParameters: {"bookingId": bookingid});
                          },
                          // tileColor: Colors.white,
                          contentPadding: const EdgeInsets.fromLTRB(10, 5, 5,
                              11),
                          title: Text(bookingDetailsApiResponse
                              ?.bookingDetails[index].parkingLotName ?? "",
                            style:  TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          subtitle: Text(bookingDetailsApiResponse
                              ?.bookingDetails[index].locationName ??
                              "",style: TextStyle(
                            color: Theme.of(context).secondaryHeaderColor
                          ),
                          ),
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
                              size: 12, color: booking_green),
                          const SizedBox(width: 4),
                          Text(
                              (bookingDetailsApiResponse?.bookingDetails[index].startDate ?? "") + (' - '),
                              style:
                              const TextStyle(color: booking_green, fontSize: 12)),
                          Text(
                              bookingDetailsApiResponse?.bookingDetails[index].endDate ?? "",
                              style:
                              const TextStyle(color: booking_green, fontSize: 12)),
                        ],
                      ),
                    ),
                     Positioned(
                        top: 25,
                        right: 130,
                        child: Text(
                          AppLocalizations.of(context)!.slotNo,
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
                            onPressed: () {

                            },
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
