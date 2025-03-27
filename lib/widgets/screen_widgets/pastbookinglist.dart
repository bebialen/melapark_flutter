

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/Ui_Colors.dart';
import '../../core/constants/router_constants.dart';
import '../../models/pastbooking_model.dart';
import '../background_img_widget.dart';
import 'emptywidget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const space_md = SizedBox(height: 15);

class PastBookingListWidget extends StatelessWidget {
  final PastBookingDetailsApiResponse? pastbookingDetailsApiResponse;
  final String allowPopup;

  const PastBookingListWidget({Key? key, required this.allowPopup, this.pastbookingDetailsApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (pastbookingDetailsApiResponse?.bookings.isEmpty ?? true) {
      // If bookingDetails is empty, show the EmptyWidget
      return EmptyWidget(
        title: AppLocalizations.of(context)!.nobookings,
        image: Image.asset('assets/images/nobookingimg.png',height: 90,), // Provide actual path
      );
    } else {
      return Stack(
        children: [

          ListView.builder(
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return Container(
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
                              String? bookingid=pastbookingDetailsApiResponse
                                  ?.bookings[index].bookingId;
                              context.pushNamed(RouterPath.ticketPage,
                                  queryParameters: {"bookingId": bookingid,"allowPopup":allowPopup});
                            },
                            // tileColor: Theme.of(context).cardTheme.color,
                            contentPadding: const EdgeInsets.fromLTRB(10, 5, 5, 11),
                            title: Text(
                              pastbookingDetailsApiResponse
                                  ?.bookings[index].parkingLotName ??
                                  "",
                              style: TextStyle(
                                fontFamily: 'Serguo UI',
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            subtitle: Text(pastbookingDetailsApiResponse
                                ?.bookings[index].locationName ??
                                "", style:  TextStyle(
                              fontFamily: 'Segoe UI',
                              //       fontWeight: FontWeight.bold,
                              color: Theme.of(context).secondaryHeaderColor,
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
                                size: 12, color: booking_green),
                            const SizedBox(width: 4),
                            Text(
                                (pastbookingDetailsApiResponse
                                    ?.bookings[index].startDate ??
                                    "") +
                                    (' - '),
                                style:
                                const TextStyle(color: booking_green, fontSize: 12,fontFamily: "Segoe UI")),
                            Text(
                                pastbookingDetailsApiResponse
                                    ?.bookings[index].endDate ??
                                    "",
                                style:
                                const TextStyle(color: booking_green, fontSize: 12,fontFamily: "Segoe UI")),
                          ],
                        ),
                      ),
                       Positioned(
                          top: 40,
                          right: 30,
                          child: Text(
                            AppLocalizations.of(context)!.slotNo,style: TextStyle(fontFamily: "Segoe UI"),
                          )),
                    ],
                  ),
                ),
              );
            },
            itemCount: pastbookingDetailsApiResponse?.bookings.length,
          ),

        ],
      );
    }
  }
}
