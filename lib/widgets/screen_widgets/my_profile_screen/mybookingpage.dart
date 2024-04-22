import 'package:flutter/material.dart';
const Color booking_green = Color(0xFF3E7C0F);

class MyBookinglist extends StatelessWidget {
  const MyBookinglist({Key? key}) : super(key: key);

  static const List<Tab> myTabs = <Tab>[
    Tab(text: 'Active'),
    Tab(text: 'Past'),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myTabs.length,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: Text(
            'My Booking',
            style: TextStyle(
              fontSize: 20.0, // Custom font size
              fontWeight: FontWeight.bold, // Custom font weight
              fontFamily: 'Montserrat', // Custom font family
            ),
          ),
          bottom: TabBar(
            tabs: myTabs,
            labelStyle: TextStyle(
              fontSize: 18.0, // Custom font size
              fontWeight: FontWeight.bold, // Custom font weight
              fontFamily: 'Montserrat',
            ),
            indicatorColor:booking_green,
            indicatorWeight: 5.0,
            indicatorSize: TabBarIndicatorSize.tab, // Set indicator size
            labelColor: booking_green, // Set green as the label color for selected tab
          ),
        ),
        body: TabBarView(
          children: myTabs.map((Tab tab) {
            final String label = tab.text!.toLowerCase();
            return Center(
              child: Text(
                'This is the $label tab',
                style: const TextStyle(fontSize: 30),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
