import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:parkochi/models/booking_model.dart';

import '../../core/constants/Ui_Colors.dart';


class ParkingspaceWidget extends StatelessWidget {
  final Organization? parkingspace;
// <<<<<<< HEAD
//   bool isLocation;
// =======
  final bool isLocation;
// >>>>>>> 0504907a647872769635f2ba81422f7c9158365c

  const ParkingspaceWidget({
    Key? key,
    this.parkingspace,
    required this.isLocation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return parkingspace != null
        ? Padding(
            padding: EdgeInsets.only(top: 15.h),
            child: Card(
// <<<<<<< HEAD
//               margin: EdgeInsets.all(5),
//               elevation: 2,
//               // surfaceTintColor: background_offwhite,
//               color: Theme.of(context).cardTheme.color, //needs change
//               clipBehavior: Clip.hardEdge,
// =======
              margin: EdgeInsets.all(5.w),
              elevation: 2,
              color: Theme.of(context).cardTheme.color,
              clipBehavior: Clip.antiAlias,
// >>>>>>> 0504907a647872769635f2ba81422f7c9158365c
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15.r)),
                  color: Theme.of(context).cardTheme.color,
                ),
                child: Padding(
// <<<<<<< HEAD
//                   padding: const EdgeInsets.all(15.0),
//                   child: Row(
//                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     // direction: Axis.horizontal,
//                     // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // Padding(
//                       //   padding:
//                       //   const EdgeInsets.only(right: 14.0, top: 8.0),
//                       //   child: Row(
//                       //     mainAxisAlignment: MainAxisAlignment.end,
//                       //     children: [
//                       //       GestureDetector(
//                       //         onTap: () {
//                       //           launchPhoneDialer(parkingspace!.phone);
//                       //         },
//                       //         child: Image(
//                       //           image: AssetImage('assets/images/call.png'),
//                       //           width: 20,
//                       //           height: 20,
//                       //         ),
//                       //       ),
//                       //     ],
//                       //   ),
//                       // ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           if (parkingspace != null) ...[
//                             if (parkingspace!.displaytag.isNotEmpty &&
//                                 parkingspace!.displaytag != "Public") ...[
//                               // This block will only be included if the condition is true
//                               Padding(
//                                 padding: const EdgeInsets.only(
//                                   top: 8.0,
//                                 ),
//                                 child: Container(
//                                   color: deeporange,
//                                   padding: const EdgeInsets.only(
//                                       left: 15,
//                                       top: 2), // Padding inside the Container
//                                   child: Text(
//                                     parkingspace!.displaytag,
//                                     style: const TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w400,
//                                       fontStyle: FontStyle.italic,
//                                       color:
//                                           booking_white, // Customize text color as needed
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.only(top: 8.0),
//                                 child: Image.asset(
//                                   'assets/images/bookmark-2.png',
//                                   width: 32, // Customize image width as needed
//                                   height:
//                                       32, // Customize image height as needed
//                                 ),
//                               ),
//                             ],
//                             // Always show the text, regardless of the displaytag value
//                             Visibility(
//                               visible: parkingspace!.displaytag.isNotEmpty &&
//                                   parkingspace!.displaytag == "Public",
//                               child: Padding(
//                                 padding: const EdgeInsets.all(5.0),
//                                 child: Flex(
//                                   direction: Axis.vertical,
//                                   children: [
//                                     Column(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           parkingspace!.orgname.length > 25
//                                               ? parkingspace!.orgname
//                                                       .substring(0, 25) +
//                                                   '...'
//                                               : parkingspace!.orgname,
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyle(
//                                               fontSize: parkingspace!
//                                                           .orgname.length >
//                                                       25
//                                                   ? MediaQuery.of(context)
//                                                           .size
//                                                           .width *
//                                                       0.030 // Adjust font size based on screen width
//                                                   : 14,
//                                               fontFamily: 'Montserrat',
//                                               fontWeight: FontWeight.w600,
//                                               color: Theme.of(context)
//                                                   .primaryColor),
//                                         ),
//                                         Text(
//                                           parkingspace!.location,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyle(
//                                             fontFamily: 'Segoe UI',
//                                             fontWeight: FontWeight.w500,
//                                             fontStyle: FontStyle.normal,
//                                             color: Theme.of(context)
//                                                 .secondaryHeaderColor,
//                                           ),
//                                         ),
//                                         Container(
//                                           decoration: BoxDecoration(
//                                               // color: Colors.red
//                                               ),
//                                           child: Image(
//                                             image: AssetImage(
//                                               parkingspace!.vehicletype == 'car'
//                                                   ? 'assets/images/vehicle.png'
//                                                   : parkingspace!.vehicletype ==
//                                                           'bike'
//                                                       ? 'assets/images/icon_bike_new.png'
//                                                       : 'assets/images/vehicle.png', // Default image if no match
//                                             ),
//                                             height: 30,
//                                             width:
//                                                 30, // Adjusts the image to fill the specified width and height
//                                             color:
//                                                 booking_greenlight, // Optional color overlay, if needed
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//
//                                     // SizedBox(
//                                     //   width: 30,
//                                     // ),
//                                     // Spacer(),
//
//                                     // SizedBox(
//                                     //   width: 20,
//                                     // ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           if (parkingspace != null &&
//                               parkingspace!.displaytag.isNotEmpty &&
//                               parkingspace!.displaytag != "Public") ...[
//                             Text(
//                               parkingspace!.orgname,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                   fontSize: 14,
//                                   fontFamily: 'Montserrat',
//                                   fontWeight: FontWeight.w600,
//                                   color: Theme.of(context).primaryColor),
//                             ),
//                           ],
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Text(
//                             AppLocalizations.of(context)!.available,
//                             style: TextStyle(
//                               color: Theme.of(context).primaryColor,
//                               fontWeight: FontWeight.w500,
//                               fontFamily: "Segoe UI",
//                               fontSize: 11,
//                             ),
//                           ),
//                           SizedBox(
//                             height: 10,
//                           ),
//                           Material(
//                             elevation: 4, // Adds shadow
//                             shape: CircleBorder(),
//                             child: CircleAvatar(
//                               backgroundColor: Colors.white,
//                               foregroundColor: Colors.white,
//                               radius: 15,
//                               child: Center(
//                                 child: Text(
//                                   parkingspace!.count.toString(),
//                                   textAlign: TextAlign.right,
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 12,
//                                     fontStyle: FontStyle.normal,
//                                     color: parkingspace!.availability != 0
//                                         ? booking_green
//                                         : red,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 10,
//                           ),
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: [
//                               Text(
//                                 isLocation ? parkingspace!.distanceinkm : "",
//                                 style: TextStyle(
//                                   fontFamily: 'Segoe UI',
//                                   fontWeight: FontWeight.w600,
//                                   fontStyle: FontStyle.normal,
//                                   color: Theme.of(context).cardColor,
//                                 ),
//                               ),
//                             ],
//                           ),
// =======
                  padding: EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (parkingspace != null) ...[
                        if (parkingspace!.displaytag.isNotEmpty &&
                            parkingspace!.displaytag != "Public")
                          Row(
                            children: [
                              Container(
                                color: Colors.deepOrange,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 15.w, vertical: 2.h),
                                child: Text(
                                  parkingspace!.displaytag,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.italic,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Image.asset(
                                'assets/images/bookmark-2.png',
                                width: 32.w,
                                height: 32.h,
                              ),
                            ],
                          ),
                        Visibility(
                          visible: parkingspace!.displaytag == "Public",
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: 200.w), // Adaptive width

                                child: Text(
                                  parkingspace!.orgname.length > 25
                                      ? parkingspace!.orgname.substring(0, 25) +
                                          '...'
                                      : parkingspace!.orgname,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: parkingspace!.orgname.length > 20
                                        ? 12.sp
                                        : 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                              ),
                              Text(
                                parkingspace!.location,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).secondaryHeaderColor,
                                ),
                              ),

                              Image(
                                height: 30.h,
                                width: 30.w,
                                color: booking_greenlight,
                                image: AssetImage(
                                  parkingspace!.vehicletype == 'car'
                                      ? 'assets/images/vehicle.png'
                                      : parkingspace!.vehicletype == 'bike'
                                          ? 'assets/images/icon_bike_new.png'
                                          : 'assets/images/vehicle.png',
                                  // Default image if no match
                                ),
                              ),
                              // Image.asset(
                              //   parkingspace!.vehicletype == 'car'
                              //       ? 'assets/images/vehicle.png'
                              //       : 'assets/images/icon_bike_new.png',
                              //   height: 30.h,
                              //   width: 30.w,
                              //   color: Colors.green,
                              // ),
                            ],
                          ),
                        ),
                      ],
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Available",
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.w500,
                              fontSize: 11.sp,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 15.r,
                            child: Center(
                              child: Text(
                                parkingspace!.availability.toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.sp,
                                  color: parkingspace!.availability != 0
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          if (isLocation)
                            Text(
                              parkingspace!.distanceinkm,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).cardColor,
                              ),
                            ),
// >>>>>>> 0504907a647872769635f2ba81422f7c9158365c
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
}

// class ParkingspaceWidget extends StatelessWidget {
//   final Organization? parkingspace;
//   bool isLocation;
//
//   ParkingspaceWidget({
//     Key? key,
//     this.parkingspace,
//     required this.isLocation,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return parkingspace != null
//         ? Padding(
//             padding: EdgeInsets.only(top: 15.h),
//             child: Card(
//               margin: EdgeInsets.all(5.w),
//               elevation: 2,
//               // surfaceTintColor: background_offwhite,
//               color: Theme.of(context).cardTheme.color, //needs change
//               clipBehavior: Clip.hardEdge,
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.all(Radius.circular(15.r)),
//                   color: Theme.of(context).cardTheme.color,
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(10.w),
//                   child: Row(
//                     // direction: Axis.horizontal,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // Padding(
//                       //   padding:
//                       //   const EdgeInsets.only(right: 14.0, top: 8.0),
//                       //   child: Row(
//                       //     mainAxisAlignment: MainAxisAlignment.end,
//                       //     children: [
//                       //       GestureDetector(
//                       //         onTap: () {
//                       //           launchPhoneDialer(parkingspace!.phone);
//                       //         },
//                       //         child: Image(
//                       //           image: AssetImage('assets/images/call.png'),
//                       //           width: 20,
//                       //           height: 20,
//                       //         ),
//                       //       ),
//                       //     ],
//                       //   ),
//                       // ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           if (parkingspace != null) ...[
//                             if (parkingspace!.displaytag.isNotEmpty &&
//                                 parkingspace!.displaytag != "Public") ...[
//                               // This block will only be included if the condition is true
//                               Padding(
//                                 padding: const EdgeInsets.only(
//                                   top: 8.0,
//                                 ),
//                                 child: Container(
//                                   color: deeporange,
//                                   padding: const EdgeInsets.only(
//                                       left: 15,
//                                       top: 2), // Padding inside the Container
//                                   child: Text(
//                                     parkingspace!.displaytag,
//                                     style:  TextStyle(
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w400,
//                                       fontStyle: FontStyle.italic,
//                                       color:
//                                           booking_white, // Customize text color as needed
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.only(top: 8.0),
//                                 child: Image.asset(
//                                   'assets/images/bookmark-2.png',
//                                   width: 32.w, // Customize image width as needed
//                                   height:
//                                       32.h // Customize image height as needed
//                                 ),
//                               ),
//                             ],
//                             // Always show the text, regardless of the displaytag value
//                             Visibility(
//                               visible: parkingspace!.displaytag.isNotEmpty &&
//                                   parkingspace!.displaytag == "Public",
//                               child: Column(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.start,
//                                 crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                 children: [
//                                   ConstrainedBox(
//                                     constraints: BoxConstraints(maxWidth: 200.w), // Adaptive width
//
//                                     child: Text(
//                                       parkingspace!.orgname.length > 25
//                                           ? parkingspace!.orgname
//                                                   .substring(0, 25) +
//                                               '...'
//                                           : parkingspace!.orgname,
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: TextStyle(
//                                           fontSize: parkingspace!.orgname.length > 20
//                                               ? 10.sp // Adjust font size based on screen width
//                                               : 14.sp,  // Default font size
//                                           fontFamily: 'Montserrat',
//                                           fontWeight: FontWeight.w600,
//                                           color: Theme.of(context)
//                                               .primaryColor),
//                                     ),
//                                   ),
//                                   Text(
//                                     parkingspace!.location,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       fontFamily: 'Segoe UI',
//                                       fontSize: 12.sp,
//                                       fontWeight: FontWeight.w500,
//                                       fontStyle: FontStyle.normal,
//                                       color: Theme.of(context)
//                                           .secondaryHeaderColor,
//                                     ),
//                                   ),
//                                   Container(
//                                     decoration: BoxDecoration(
//                                         // color: Colors.red
//                                         ),
//                                     child: Image(
//                                       image: AssetImage(
//                                         parkingspace!.vehicletype == 'car'
//                                             ? 'assets/images/vehicle.png'
//                                             : parkingspace!.vehicletype ==
//                                                     'bike'
//                                                 ? 'assets/images/icon_bike_new.png'
//                                                 : 'assets/images/vehicle.png', // Default image if no match
//                                       ),
//                                       height: 30.h,
//                                       width:
//                                           30.w, // Adjusts the image to fill the specified width and height
//                                       color:
//                                           booking_greenlight, // Optional color overlay, if needed
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           if (parkingspace != null &&
//                               parkingspace!.displaytag.isNotEmpty &&
//                               parkingspace!.displaytag != "Public") ...[
//                             Text(
//                               parkingspace!.orgname,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                   fontSize: 14.sp,
//                                   fontFamily: 'Montserrat',
//                                   fontWeight: FontWeight.w600,
//                                   color: Theme.of(context).primaryColor),
//                             ),
//                           ],
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//
//                           Text(
//                             AppLocalizations.of(context)!.available,
//                             style: TextStyle(
//                               color: Theme.of(context).primaryColor,
//                               fontWeight: FontWeight.w500,
//                               fontFamily: "Segoe UI",
//                               fontSize: 11.sp,
//                             ),
//                           ),
//                           SizedBox(
//                             height: 10,
//                           ),
//                           Material(
//                             elevation: 4, // Adds shadow
//                             shape: CircleBorder(),
//                             child: CircleAvatar(
//                               backgroundColor: Colors.white,
//                               foregroundColor: Colors.white,
//                               radius: 15.r,
//                               child: Center(
//                                 child: Text(
//                                   parkingspace!.count.toString(),
//                                   textAlign: TextAlign.right,
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 12.sp,
//                                     fontStyle: FontStyle.normal,
//                                     color: parkingspace!.availability != 0
//                                         ? booking_green
//                                         : red,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 10.h,
//                           ),
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: [
//                               FittedBox(
//                                 fit:BoxFit.scaleDown,
//                                 child: Text(
//                                   isLocation ? parkingspace!.distanceinkm : "",
//                                   style: TextStyle(
//                                     fontFamily: 'Segoe UI',
//                                     fontSize: 14.sp,
//                                     fontWeight: FontWeight.w600,
//                                     fontStyle: FontStyle.normal,
//                                     color: Theme.of(context).cardColor,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           )
//         : const SizedBox();
//   }
//
//   void launchPhoneDialer(String phoneNumber) async {
//     final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
//     if (await canLaunch(phoneUri.toString())) {
//       await launch(phoneUri.toString());
//     } else {
//       // Optionally, you can use a Snackbar or other UI notification
//       // to inform the user of the failure to launch the dialer.
//     }
//   }
// }
