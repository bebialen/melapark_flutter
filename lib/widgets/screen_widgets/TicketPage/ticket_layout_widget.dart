import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:winpark/blocks/payment/booking_cancel/payment_cancel_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_slot_widget.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../../../blocks/payment/booking_cancel/payment_cancel_bloc.dart';
import 'customClipper.dart';
import 'customPainter.dart';

class TicketLayoutWidget extends StatelessWidget {
  // Add the TicketData information as properties
  final String paymentID;
  final String name;
  final String contact;
  final String vehicle;
  final String location;
  final String parkinglotName;
  final String bookingStatus;
  final String amount;
  final String bookingId;

  final String startDate;
  final String endDate;
  final String duration;
  final String parkingNumber;
  final String razorpayId;

  TicketLayoutWidget({
    required this.paymentID,
    required this.name,
    required this.contact,
    required this.vehicle,
    required this.location,
    required this.parkinglotName,
    required this.bookingStatus,
    required this.amount,
    required this.startDate,
    required this.duration,
    required this.endDate,
    required this.parkingNumber,
    required this.bookingId,
    required this.razorpayId,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(10),
        child: Center(
          child: ClipPath(
            clipper: DolDurmaClipper(holeRadius: 30, bottom: 165),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                        bottomLeft: Radius.circular(10)),
                    color: booking_white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text('Payment ID:',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: dimblack)),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      children: [
                                        Text('$paymentID',
                                            style: TextStyle(
                                                color: booking_grey500,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 18)),
                                      ],
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        // Define the behavior for the tap event
                                        print('Image tapped');
                                      },
                                      child: PopupMenuButton<String>(
                                        color: Colors.white,
                                        icon: Container(
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(color: Colors.white),
                                          child: Image.asset(
                                            'assets/images/kebab.png',
                                            color: booking_green,
                                            height:30.0, // Set the desired height of the image
                                            width:30.0,
                                          ),
                                        ),
                                        onSelected: (String value) {
                                          // Handle the selected value here
                                        },
                                        itemBuilder: (BuildContext context) =>
                                            <PopupMenuEntry<String>>[
                                          PopupMenuItem<String>(
                                            value: 'Share',
                                            child: Text('Share'),
                                          ),
                                          PopupMenuItem<String>(
                                            value: 'Export',
                                            child: Text('Export'),
                                          ),
                                          PopupMenuItem<String>(
                                            onTap: () async{

                                              bookingCancelDialog(context);
                                              try {
                                                // Call your booking cancel API here
                                                cancelBooking(context); // Assuming cancelBooking is your async API function
                                                // Booking successfully canceled
                                              } catch (e) {
                                                // Handle error
                                                print('error---------${e}');
                                              } finally {
                                                // Hide loading indicator
                                                Navigator.pop(context);
                                              }
                                            },
                                            value: 'Cancel',
                                            child: Text('Cancel'),
                                          ),
                                          PopupMenuItem<String>(
                                            value: 'Extend',
                                            child: Text('Extend'),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
// <<<<<<< HEAD
//                                 Column(
//                                   children: [
//                                     Text(location,
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: 16)),
//                                     Text(parkinglotName,
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.w400,
//                                             fontSize: 14,
//                                             color: dimblack)),
//                                   ],
//                                 )
                                Text(parkinglotName,
                                    softWrap: true,
                                    maxLines: 3,
                                    style: TextStyle(
                                      color: booking_grey500,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ))
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(location,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: semiblackshade,
                                        fontSize: 14)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 0.5,
                              width: MediaQuery.of(context).size.width - 60,
                              color: black12,
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 12.0), // Bottom padding of 8.0
                                  child: Text('Name:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                          color: Colors.black54)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 12.0), // Bottom padding of 8.0
                                  child: Text('Contact:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                          color: Colors.black54)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 12.0), // Bottom padding of 8.0
                                  child: Text('Vehicle:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                          color: Colors.black54)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 0.0), // Bottom padding of 8.0
                                  child: Text('Booking Status:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                          color: Colors.black54)),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 10.0,
                                      left: 10.0,
                                      right: 0.0,
                                      top: 0.0), // Bottom and left padding
                                  child: Text(name,
                                      style: TextStyle(
                                          color: booking_grey500,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 10.0,
                                      left: 10.0,
                                      right: 0.0,
                                      top: 0.0), // Bottom and left padding
                                  child: Text(contact,
                                      style: TextStyle(
                                          color: booking_grey500,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 10.0,
                                      left: 10.0,
                                      right: 0.0,
                                      top: 0.0), // Bottom and left padding
                                  child: Text(vehicle,
                                      style: TextStyle(
                                          color: booking_grey500,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 0.0,
                                      left: 10.0,
                                      right: 0.0,
                                      top: 0.0), // Bottom and left padding
                                  child: Text(bookingStatus,
                                      style: TextStyle(
                                          color: booking_grey500,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16)),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 0.5,
                              width: MediaQuery.of(context).size.width - 60,
                              color: black12,
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        TicketSlotWidget(
                          startDate: startDate,
                          duration: duration,
                          endDate: endDate,
                          parkinglotName: parkinglotName,
                          parkingNumber: parkingNumber,
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              child: Text(
                                  'Parking slot will be assigned at parking gate',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                      color: dimblack)),
                            ),
                          ],
                        ),
                        SizedBox(height: 17),
                        CustomPaint(
                          size: Size(MediaQuery.of(context).size.width - 40, 1),
                          painter:
                              DashedLinePainter(dashWidth: 7.5, dashSpace: 12),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("Amount Details",
                                style: TextStyle(
                                    color: booking_grey500,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16)),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 8.0), // Bottom padding of 8.0
                                  child: Text('Service Charge:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                          color: dimblack)),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 8.0,
                                      left: 10.0,
                                      right: 0.0,
                                      top: 0.0), // Bottom and left padding
                                  child: Row(
                                    children: [
                                      Icon(Icons.currency_rupee_outlined,
                                          size: Checkbox.width),
                                      //--------------------------------since value added service is not added in api,i will use '0.0' as its value--------------------
                                      Text('0.0',
                                          style: TextStyle(
                                              color: booking_grey500,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 18)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 0.5,
                              width: MediaQuery.of(context).size.width - 60,
                              color: black12,
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 8.0,
                                      bottom: 4.0), // Bottom padding of 8.0
                                  child: Text('Total:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                          color: dimblack)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 8.0), // Bottom padding of 8.0
                                  child: Text('(Including GST)',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12,
                                          color: dimblack)),
                                )
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 8.0,
                                      left: 10.0,
                                      right: 0.0,
                                      top: 0.0), // Bottom and left padding
                                  child: Row(
                                    children: [
                                      Icon(Icons.currency_rupee_outlined,
                                          size: Checkbox.width),
                                      Text(amount,
                                          style: TextStyle(
                                              color: booking_grey500,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 18)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );


  }

 void cancelBooking(context) async {
    print('cancel booking: bookingId: ${bookingId} paymentiD: ${paymentID} razorpayId: ${razorpayId}');
    context.read<BookingCancelBloc>().add(PostBookingCancel(bookingId, paymentID, razorpayId));
  }

  void bookingCancelDialog(context){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            padding: EdgeInsets.zero,
            decoration: BoxDecoration(color: Colors.white),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Booking Started',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                  // Add some space between the icon and text
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
