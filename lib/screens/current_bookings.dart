import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/blocks/bookings/remote_bookings_bloc.dart';
import 'package:winpark/blocks/bookings/remote_bookings_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/injection_container.dart';
import 'package:winpark/widgets/custom_list.dart';
import 'package:winpark/widgets/screen_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../core/constants/text_constants.dart';

class DailyBookings extends StatelessWidget {
  const DailyBookings({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemoteBookingsBloc>(
      create: (context) => sl()..add(const GetBookings()),
      child:  Scaffold(
        body: Column(
            // decoration:
            //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
            children: [
              Expanded(
                  flex: 1,
                  child: ScreenBuilderWidget(
                    pageTitle: Row(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.currentBooking,
                          style: TextStyle(color: booking_white,fontSize: 15),
                        ),
                      ],
                    ),
                    child: CurrentBookingList(),
                  ))
            ]),
      ),
    );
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
        if (state is RemoteBookingsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteBookingsError) {
          return const Center(child: Icon(Icons.refresh));
        }
        if (state is RemoteBookingsDone) {
          String allowpopup='false';
          return BookingListWidget(allowPopup:allowpopup,
            bookingDetailsApiResponse: state.bookingDetailsApiResponse!);
        }
        return const SizedBox();
      },
    );
  }
}
