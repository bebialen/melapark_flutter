import 'package:flutter/material.dart';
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
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookingPage(organization: organization),
              ),
            );
          },
          child: Text('Book Now'),
        ),
      ),
    );
  }
}
