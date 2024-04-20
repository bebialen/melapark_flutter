

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/features/booking/presentation/bloc/bookings/remote/remote_booking_event.dart';
import 'package:winpark/features/booking/presentation/bloc/bookings/remote/remote_bookings_state.dart';
import 'package:winpark/features/booking/presentation/widgets/Custom_list.dart';



class DailyBookings extends StatelessWidget {
  const DailyBookings({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppbar(context),
      body: _buildBody(),
    );
  }

  AppBar _buildAppbar(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;
    return AppBar(
      title: Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 19.0),
          child: const Text(
            'All bookings',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      flexibleSpace: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/home_img_bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      toolbarHeight: appBarHeight,
    );
  }

  Widget _buildBody() {
    return BlocBuilder<RemoteBookingsBloc, RemoteBookingsState>(
      builder: (_, state) {
        if (state is RemoteBookingsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteBookingsError) {
          return const Center(child: Icon(Icons.refresh));
        }
        if (state is RemoteBookingsDone) {
          return BookingListWidget(bookings: state.bookings!); // Pass the bookings data to ListWidget
        }
        return const SizedBox();
      },
    );
  }
}
