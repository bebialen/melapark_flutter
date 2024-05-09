import 'package:flutter/cupertino.dart';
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
        ? Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Card(
              elevation: 4.0,
              shadowColor: Colors.white,
              surfaceTintColor: Colors.white,
              color: Colors.white,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: 4.0), // Adjust padding between texts
                            child: Row(
                              children: [
                                if (parkingspace != null &&
                                    parkingspace!.displaytag.isNotEmpty &&
                                    parkingspace!.displaytag != "Public") ...[
                                  Container(
                                    color: Colors
                                        .deepOrange, // Set the background color to orange
                                    padding: const EdgeInsets.only(
                                        left: 4,
                                        top: 2), // Optional: Add padding
                                    child: Text(
                                      parkingspace!.displaytag,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors
                                            .white, // Customize text color as needed
                                      ),
                                    ),
                                  ),
                                  Image.asset(
                                    'assets/images/bookmark-2.png', // Replace with your image path
                                    width:
                                        36.5, // Adjust image width as needed
                                    height:
                                        36.5, // Adjust image height as needed
                                  ),
                                ],
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: 4.0), // Adjust padding between texts
                            child: Text('KSRTC'),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: 4.0), // Adjust padding between texts
                            child: Text('Guruvayor'),
                          ),
                          Text(
                              'car , bike'), // No bottom padding needed as it's the last item
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(
                            8.0), // Adjust the padding value as needed
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.phone,
                              color: Colors.blue,
                            ),
                            SizedBox(height: 20),
                            Text('0.18 KM'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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
