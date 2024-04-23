import 'package:flutter/material.dart';
import 'package:winpark/models/booking_model.dart';

import '../../../features/widgets/booknow_widgets/togglebuttonbooking.dart';

class BookingPage extends StatefulWidget {
  final Organization organization;

  const BookingPage({Key? key, required this.organization}) : super(key: key);

  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  // State variables to track whether "Book Now" and "Book Later" buttons are clicked
  bool isBookNowClicked = false;
  bool isBookLaterClicked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ToggleButtonsSample(title: '${widget.organization.orgname.toString()}')
    );
  }

}
