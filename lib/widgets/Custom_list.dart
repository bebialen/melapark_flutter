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
  final String allowPopup;

  const BookingListWidget({Key? key,  required this.allowPopup,this.bookingDetailsApiResponse,})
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
            // margin: const EdgeInsets.all(12.0),
            margin: const EdgeInsets.all(11.0),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(12),
              // Example: 12 as the radius value
              color: Theme.of(context).cardTheme.color,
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
                        onTap: (){
                          print('allowPopup--------in customList ${allowPopup}');
                          String? bookingid=bookingDetailsApiResponse
                              ?.bookingDetails[index].bookingId;
                          context.pushNamed(RouterPath.ticketPage,
                              queryParameters: {"bookingId": bookingid,"allowPopup":allowPopup});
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
                            const TextStyle(color: booking_green, fontSize: 12,fontWeight: FontWeight.w500)),
                        Text(
                            bookingDetailsApiResponse?.bookingDetails[index].endDate ?? "",
                            style:
                            const TextStyle(color: booking_green, fontSize: 12,fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  Positioned(
                      top: 42.5,
                      right: 130,
                      child: Text(
                        AppLocalizations.of(context)!.slotNo,
                      )),
                  Positioned(
                    top: 25,
                    bottom: 5,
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
          );
        },
        itemCount: bookingDetailsApiResponse?.bookingDetails.length,
      );
    }
  }
}
