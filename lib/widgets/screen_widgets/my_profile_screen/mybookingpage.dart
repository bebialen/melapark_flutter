import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../blocks/bookings/remote_booking_event.dart';
import '../../../blocks/bookings/remote_bookings_state.dart';
import '../../../blocks/pastbooking/remote_pastbooking_event.dart';
import '../../../blocks/pastbooking/remote_pastbookings_state.dart';
import '../../../core/constants/text_constants.dart';
import '../../Custom_list.dart';
import '../pastbookinglist.dart';
const Color booking_green = Color(0xFF3E7C0F);

class MyBookinglist extends StatelessWidget {
  const MyBookinglist({Key? key}) : super(key: key);

  static const List<Tab> myTabs = <Tab>[
    Tab(text: active),
    Tab(text:past),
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
          title: const Text(
            myBooking,
            style: TextStyle(
              fontSize: 18.0, // Custom font size
            ),
          ),
          bottom: const TabBar(
            tabs: myTabs,
            labelStyle: TextStyle(
              fontSize: 18.0, // Custom font size
              fontFamily: 'Montserrat',
            ),
            indicatorColor:booking_green,
            indicatorWeight: 5.0,
            indicatorSize: TabBarIndicatorSize.tab, // Set indicator size
            labelColor: booking_green, // Set green as the label color for selected tab
          ),
        ),
        body: TabBarView(
    // children: myTabs.map((Tab tab) {
    // final String label = tab.text!.toLowerCase();
    //
    // return label == 'active' ? Center(
          children:[
        BlocBuilder<RemoteBookingsBloc, RemoteBookingsState>(
              builder: (_, state) {
                if (state is RemoteBookingsLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is RemoteBookingsError) {
                  return const Center(child: Icon(Icons.refresh));
                }
                if (state is RemoteBookingsDone) {
                  return BookingListWidget(
                      bookingDetailsApiResponse: state
                          .bookingDetailsApiResponse!); // Pass the bookings data to ListWidget
                }
                return const SizedBox();
              },
    ),
            BlocBuilder<RemotePastBookingsBloc, RemotePastBookingsState>(
              builder: (_, state) {
                if (state is RemotePastBookingsLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is RemotePastBookingsError) {
                  return const Center(child: Icon(Icons.refresh));
                }
                if (state is RemotePastBookingsDone) {
                  return PastBookingListWidget(
                      pastbookingDetailsApiResponse: state
                          .pastbookingDetailsApiResponse!); // Pass the bookings data to ListWidget
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
