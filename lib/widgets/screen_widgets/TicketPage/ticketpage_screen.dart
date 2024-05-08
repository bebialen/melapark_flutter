import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/appbar_widgets/appBar_booknowscreen_widget.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_layout_widget.dart';
import 'package:ticket_widget/ticket_widget.dart';

import 'customBottom_TicketPageBar.dart';

class TicketPageScreen extends StatefulWidget {
  @override
  _TicketPageScreenState createState() => _TicketPageScreenState();
}

class _TicketPageScreenState extends State<TicketPageScreen> {
  @override
  Widget build(BuildContext context) {
    // Implement your build method her
    return Scaffold(
      backgroundColor: background_lightGrey,
      appBar: CustomAppBar(title: 'Booking Details',backgroundColor: background_lightGrey,arrowColor:Colors.white,titleColor:Colors.white),
      body: TicketLayoutWidget(
        paymentID: '205',
        name: 'ELCIALALLEDONLINE',
        contact: '9745663332',
        vehicle: 'KL26AD4422',
        location: 'Technopark',
        subLocation: 'Kazhakoottam',
        bookingStatus: 'Reserved',
        amount:'0.0',
      ),
      bottomNavigationBar: CustomBottomTicketPage(),
    );  // Placeholder: Replace with your actual widget
  }
}
