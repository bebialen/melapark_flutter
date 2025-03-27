import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/bookings/remote_booking_event.dart';
import 'package:parkochi/blocks/bookings/remote_bookings_state.dart';
import 'package:parkochi/widgets/custom_list.dart';
import 'package:parkochi/widgets/screen_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../blocks/pastbooking/remote_pastbooking_event.dart';
import '../blocks/pastbooking/remote_pastbookings_state.dart';
import '../widgets/background_img_widget.dart';
import '../widgets/screen_widgets/pastbookinglist.dart';

class PastBookings extends StatelessWidget {
  const PastBookings({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Column(
          // decoration:
          //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
            children: [
              Expanded(
                  flex: 1,
                    child: PastBookingList(),
                  ),
            ]),

        const BackgroundImageWidget(),

      ],
    );
  }
}

class PastBookingList extends StatelessWidget {
  const PastBookingList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return
        BlocBuilder<RemotePastBookingsBloc, RemotePastBookingsState>(
          builder: (_, state) {
            if (state is RemotePastBookingsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is RemotePastBookingsError) {
              return const Center(child: Icon(Icons.refresh));
            }
            if (state is RemotePastBookingsDone) {
              String allowpopup='true';
              return PastBookingListWidget(allowPopup:allowpopup,
                  pastbookingDetailsApiResponse: state
                      .pastbookingDetailsApiResponse!); // Pass the bookings data to ListWidget
            }
            return const SizedBox();
          },
        );
  }
}
