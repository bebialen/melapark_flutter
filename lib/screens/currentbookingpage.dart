import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/blocks/bookings/remote_bookings_state.dart';
import 'package:winpark/widgets/custom_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CurrentBookings extends StatelessWidget {
  const CurrentBookings({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Column(
      // decoration:
      //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
        children: [
          Expanded(
              flex: 1,
                child: CurrentBookingList(),
              )
        ]);
  }
}

class CurrentBookingList extends StatelessWidget {
  const CurrentBookingList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteBookingsBloc, RemoteBookingsState>(
      builder: (_, state) {
        print(state);
        if (state is RemoteBookingsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteBookingsError) {
          return const Center(child: Icon(Icons.refresh));
        }
        // if (state == null) {
        //   return const Center(child:Text('no data found'));
        // }
        if (state is RemoteBookingsDone) {
          String allowpopup='true';
          return BookingListWidget(allowPopup:allowpopup,
              bookingDetailsApiResponse: state
                  .bookingDetailsApiResponse!); // Pass the bookings data to ListWidget
        }
        return const SizedBox();
      },
    );
  }
}
