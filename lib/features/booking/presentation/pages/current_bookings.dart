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
      appBar: _buildAppbar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppbar() {
    return AppBar(
      title: const Text(
        'All bookings',
        style: TextStyle(color: Colors.black),
      ),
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
