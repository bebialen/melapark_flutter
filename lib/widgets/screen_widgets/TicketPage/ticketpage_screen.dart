import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/widgets/appbar_widgets/appBar_booknowscreen_widget.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_layout_widget.dart';


class TicketPageScreen extends StatefulWidget {
  @override
  _TicketPageScreenState createState() => _TicketPageScreenState();
}

class _TicketPageScreenState extends State<TicketPageScreen> {
  @override
  Widget build(BuildContext context) {
    // Implement your build method her
    return Scaffold(
      appBar: CustomAppBar(title: 'Booking Details',),
      body: TicketLayoutWidget(),
      bottomNavigationBar: BottomAppBar(),
    );  // Placeholder: Replace with your actual widget
  }
}
