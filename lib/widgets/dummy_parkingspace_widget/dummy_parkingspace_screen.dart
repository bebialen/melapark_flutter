import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/models/booking_model.dart';

import '../screen_widgets/BookNow&Booklater/bookingpage_screen.dart'; // Make sure to import BookingPage

class DummyParkingspaceScreen extends StatelessWidget {
  final Organization organization; // Store the Organization object
  final String orgname; // Store the organization name

  const DummyParkingspaceScreen({
    Key? key,
    required this.organization,
    required this.orgname,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Print the value of the Organization object and orgname
    print('Organization: ${organization.toString()}');
    print('Organization Name: $orgname');

    return Scaffold(
      appBar: AppBar(
        title: Text('Dummy Parkingspace'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigate to BookingPage with the organization object
            context.pushNamed(RouterPath.bookingPage,
                extra: this.organization,
                queryParameters: {
                  "parkingSpaceId": "733726dc-c7a8-11ed-952f-06c1cd647290"
                });
          },
          child: Text('Book Now'),
        ),
      ),
    );
  }
}
