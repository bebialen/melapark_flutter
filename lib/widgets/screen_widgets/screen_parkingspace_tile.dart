import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:parkochi/models/booking_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../core/constants/Ui_Colors.dart';
import '../../core/constants/text_constants.dart';

class ParkingspaceWidget extends StatelessWidget {
  final Organization? parkingspace;
  bool isLocation;

  ParkingspaceWidget({
    Key? key,
    this.parkingspace,
    required this.isLocation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return parkingspace != null
        ? Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Card(
              margin: EdgeInsets.all(5),
              elevation: 2,
              // surfaceTintColor: background_offwhite,
              color: Theme.of(context).cardTheme.color, //needs change
              clipBehavior: Clip.hardEdge,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: Theme.of(context).cardTheme.color,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Flex(
                    direction: Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Padding(
                      //   padding:
                      //   const EdgeInsets.only(right: 14.0, top: 8.0),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.end,
                      //     children: [
                      //       GestureDetector(
                      //         onTap: () {
                      //           launchPhoneDialer(parkingspace!.phone);
                      //         },
                      //         child: Image(
                      //           image: AssetImage('assets/images/call.png'),
                      //           width: 20,
                      //           height: 20,
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (parkingspace != null) ...[
                            if (parkingspace!.displaytag.isNotEmpty &&
                                parkingspace!.displaytag != "Public") ...[
                              // This block will only be included if the condition is true
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 8.0,
                                ),
                                child: Container(
                                  color: deeporange,
                                  padding: const EdgeInsets.only(
                                      left: 15,
                                      top: 2), // Padding inside the Container
                                  child: Text(
                                    parkingspace!.displaytag,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.italic,
                                      color:
                                          booking_white, // Customize text color as needed
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Image.asset(
                                  'assets/images/bookmark-2.png',
                                  width: 32, // Customize image width as needed
                                  height:
                                      32, // Customize image height as needed
                                ),
                              ),
                            ],
                            // Always show the text, regardless of the displaytag value
                            Visibility(
                              visible: parkingspace!.displaytag.isNotEmpty &&
                                  parkingspace!.displaytag == "Public",
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Flex(
                                  direction: Axis.vertical,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        FittedBox(
                                          fit: BoxFit.fitWidth,
                                          child: Text(
                                            parkingspace!.orgname.length > 25
                                                ? parkingspace!.orgname
                                                        .substring(0, 25) +
                                                    '...'
                                                : parkingspace!.orgname,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                fontSize: parkingspace!.orgname.length > 20
                                                    ? MediaQuery.of(context).size.width * 0.035  // Adjust font size based on screen width
                                                    : 14,  // Default font size
                                                fontFamily: 'Montserrat',
                                                fontWeight: FontWeight.w600,
                                                color: Theme.of(context)
                                                    .primaryColor),
                                          ),
                                        ),
                                        Text(
                                          parkingspace!.location,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'Segoe UI',
                                            fontWeight: FontWeight.w500,
                                            fontStyle: FontStyle.normal,
                                            color: Theme.of(context)
                                                .secondaryHeaderColor,
                                          ),
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                              // color: Colors.red
                                              ),
                                          child: Image(
                                            image: AssetImage(
                                              parkingspace!.vehicletype == 'car'
                                                  ? 'assets/images/vehicle.png'
                                                  : parkingspace!.vehicletype ==
                                                          'bike'
                                                      ? 'assets/images/icon_bike_new.png'
                                                      : 'assets/images/vehicle.png', // Default image if no match
                                            ),
                                            height: 30,
                                            width:
                                                30, // Adjusts the image to fill the specified width and height
                                            color:
                                                booking_greenlight, // Optional color overlay, if needed
                                          ),
                                        ),
                                      ],
                                    ),

                                    // SizedBox(
                                    //   width: 30,
                                    // ),
                                    // Spacer(),

                                    // SizedBox(
                                    //   width: 20,
                                    // ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      Row(
                        children: [
                          if (parkingspace != null &&
                              parkingspace!.displaytag.isNotEmpty &&
                              parkingspace!.displaytag != "Public") ...[
                            Text(
                              parkingspace!.orgname,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).primaryColor),
                            ),
                          ],
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [

                          Text(
                            AppLocalizations.of(context)!.available,
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Segoe UI",
                              fontSize: 11,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Material(
                            elevation: 4, // Adds shadow
                            shape: CircleBorder(),
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.white,
                              radius: 15,
                              child: Center(
                                child: Text(
                                  parkingspace!.count.toString(),
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    fontStyle: FontStyle.normal,
                                    color: parkingspace!.availability != 0
                                        ? booking_green
                                        : red,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              FittedBox(
                                fit:BoxFit.scaleDown,
                                child: Text(
                                  isLocation ? parkingspace!.distanceinkm : "",
                                  style: TextStyle(
                                    fontFamily: 'Segoe UI',
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FontStyle.normal,
                                    color: Theme.of(context).cardColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        : const SizedBox();
  }

  void launchPhoneDialer(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunch(phoneUri.toString())) {
      await launch(phoneUri.toString());
    } else {
      // Optionally, you can use a Snackbar or other UI notification
      // to inform the user of the failure to launch the dialer.
    }
  }
}
