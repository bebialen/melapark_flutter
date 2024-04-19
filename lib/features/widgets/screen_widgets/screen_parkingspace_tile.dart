import 'package:flutter/material.dart';
import 'package:winpark/features/booking/domain/entities/parkingspace.dart';
import 'package:url_launcher/url_launcher.dart';

class ParkingspaceWidget extends StatelessWidget {
  final ParkingspaceEntity? parkingspace;

  const ParkingspaceWidget({
    Key? key,
    this.parkingspace,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return parkingspace != null
        ? Container(
      margin: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.white38.withOpacity(0.3),
            spreadRadius: 6,
            blurRadius: 6,
            offset: Offset(0, 3),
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
            Positioned(
              top: 0,
              left:0,
              child: parkingspace!.displaytag == 'Employee only'
                  ? Row(
                children: [
                  SizedBox(width: 8), // Add space to the left of the image
                  Image.asset(
                    'assets/images/displayTag.png', // Image for 'Employee only' display tag
                    height: 25, // Adjust height as needed
                  ),
                ],
              )
                  : SizedBox(), // Empty SizedBox for other display tags
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                title: Text(
                  '${parkingspace!.orgname}',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text(
                      "${parkingspace!.location}",
                      style: TextStyle(
                        fontFamily: 'Segoe UI',
                      ),
                    ),
                    SizedBox(height: 4),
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
                          SizedBox(width: 8), // Add spacing between the icon and the text
                          Text(
                            "${parkingspace!.distanceinkm}",
                            style: TextStyle(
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
            Positioned(
              top: 20,
              right: 30,
              child: GestureDetector(
                onTap: () {
                  _launchPhoneDialer(parkingspace!.phone.toString());
                },
                child: Padding(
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
        : SizedBox();
  }
}

void _launchPhoneDialer(String phoneNumber) async {
  final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunch(phoneUri.toString())) {
    await launch(phoneUri.toString());
  } else {
    print('Could not launch the phone dialer for: $phoneUri');
    // Optionally, you can use a Snackbar or other UI notification
    // to inform the user of the failure to launch the dialer.
  }
}

