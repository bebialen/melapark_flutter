import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:winpark/models/booking_model.dart';

import '../../core/constants/text_constants.dart';

class ParkingspaceWidget extends StatelessWidget {
  final Organization? parkingspace;

  const ParkingspaceWidget({
    Key? key,
    this.parkingspace,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return parkingspace != null
        ? Container(
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.white10.withOpacity(0.5),
            spreadRadius: 5,
            blurRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // Only show the space and the Positioned widget if the displaytag is not "Public" and is not empty
            if (parkingspace != null && parkingspace!.displaytag.isNotEmpty && parkingspace!.displaytag != "Public") ...[
              // Render the Positioned widget
              Positioned(
                top: 10,
                left: 0,
                child: Row(
                  children: [
                    // Wrap the Text widget in a Container with an orange background
                    Container(
                      color: Colors.deepOrange, // Set the background color to orange
                      padding: const EdgeInsets.only(left: 4, top: 2), // Optional: Add padding
                      child: Text(
                        parkingspace!.displaytag,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // Customize text color as needed
                        ),
                      ),
                    ),Image.asset('assets/images/bookmark-2.png', // Replace with your image path
                      width: 36.5, // Adjust image width as needed
                      height: 36.5, // Adjust image height as needed
                    ),
                    // Add spacing between the image and the text
                  ],
                ),
              ),
            ],
            // Main content container
            Container(
              padding: EdgeInsets.only(
                top: parkingspace!.displaytag != "Public" ? 45.0 : 15.0,
                left: 8.0,
                right: 8.0,
                bottom: 10.0,
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                title: Text(
                  parkingspace!.orgname,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text(
                      parkingspace!.location,
                      style: const TextStyle(
                        fontFamily: 'Segoe UI',
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                parkingspace!.vehicletype == 'car'
                                    ? Icons.directions_car
                                    : parkingspace!.vehicletype == 'bike'
                                    ? Icons.motorcycle
                                    : Icons.directions_car,
                                color: Colors.green,
                              ),
                              Text(
                                parkingspace!.distanceinkm,
                                style: const TextStyle(
                                  fontFamily: 'Segoe UI',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Phone icon
            Positioned(
              top: 10,
              right: 20,
              child: GestureDetector(
                onTap: () {
                  _launchPhoneDialer(parkingspace!.phone.toString());
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.phone,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    )
        : const SizedBox();
  }

  void _launchPhoneDialer(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunch(phoneUri.toString())) {
      await launch(phoneUri.toString());
    } else {
      print('$failedLaunch $phoneUri');
      // Optionally, you can use a Snackbar or other UI notification
      // to inform the user of the failure to launch the dialer.
    }
  }
}
