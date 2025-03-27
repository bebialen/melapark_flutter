import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';

import '../../../blocks/bookings/remote_booking_event.dart';
import '../../../blocks/bookings/remote_bookings_bloc.dart';
import '../../../blocks/bookings/remote_bookings_state.dart';
import '../../../blocks/pastbooking/remote_pastbooking_event.dart';
import '../../../blocks/pastbooking/remote_pastbookings_bloc.dart';
import '../../../blocks/pastbooking/remote_pastbookings_state.dart';
import '../../../core/constants/text_constants.dart';
import '../../../injection_container.dart';
import '../../Custom_list.dart';
import '../../background_img_widget.dart';
import '../pastbookinglist.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MyBookinglist extends StatelessWidget {
  const MyBookinglist({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define the tabs here where context is available
    final List<Tab> myTabs = <Tab>[
      Tab(text: AppLocalizations.of(context)!.active),
      Tab(text: AppLocalizations.of(context)!.past),
    ];

    return MultiBlocProvider(
      providers: [
        BlocProvider<RemoteBookingsBloc>(
          create: (context) => sl()..add(const GetBookings()),
        ),
        BlocProvider<RemotePastBookingsBloc>(
          create: (context) => sl()..add(const GetPastBookings()),
        ),
      ],
      child: DefaultTabController(
        length: myTabs.length,
        child: Scaffold(
          appBar: AppBar(
            surfaceTintColor: booking_white,
              leading: Platform.isIOS
                  ? CupertinoNavigationBarBackButton(  // iOS-specific back button
                color: booking_green,  // Set the color as booking_green for iOS
                onPressed: () {
                  Navigator.of(context).pop();  // Pop the current route on iOS
                },
              )
                  : IconButton(  // Android or other platforms
                icon: Icon(
                  Icons.arrow_back,
                  color: booking_green,  // Set the color as booking_green for Android
                ),
                onPressed: () {
                  Navigator.of(context).pop();  // Pop the current route on Android
                },
              ),
            title: Text(
              AppLocalizations.of(context)!.myBooking,
              style: TextStyle(
                fontSize: 18.0,
                fontFamily: 'Montserrat-Regular',
                color: Theme.of(context).appBarTheme.titleTextStyle?.color,
              ),
            ),
            centerTitle: false,
            bottom: TabBar(
              tabs: myTabs,
              labelStyle: TextStyle(
                fontSize: 17.0,
                fontFamily: 'Segoe_UI',
             //   fontWeight: FontWeight.w600,
              ),
              indicatorColor: booking_green,
              indicatorWeight: 5.0,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: booking_green,
            ),
          ),
          body: TabBarView(
            children: [
              Stack(
                children: [
                  BlocBuilder<RemoteBookingsBloc, RemoteBookingsState>(
                    builder: (_, state) {
                      if (state is RemoteBookingsLoading) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (state is RemoteBookingsError) {
                        return Center(child: Icon(Icons.refresh));
                      }
                      if (state is RemoteBookingsDone) {
                        String allowpopup='true';
                        return BookingListWidget(allowPopup:allowpopup,
                          bookingDetailsApiResponse: state.bookingDetailsApiResponse!,
                        );
                      }
                      return SizedBox();
                    },
                  ),
                  const BackgroundImageWidget(),

                ],
              ),
              Stack(
                children: [
                  BlocBuilder<RemotePastBookingsBloc, RemotePastBookingsState>(
                    builder: (_, state) {
                      if (state is RemotePastBookingsLoading) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (state is RemotePastBookingsError) {
                        return Center(child: Icon(Icons.refresh));
                      }
                      if (state is RemotePastBookingsDone) {
                        if (state.pastbookingDetailsApiResponse!.bookings.isEmpty) {
                          return SizedBox();
                        } else {
                          String allowpopup='true';
                          return PastBookingListWidget(allowPopup: allowpopup,
                            pastbookingDetailsApiResponse: state.pastbookingDetailsApiResponse!,
                          );
                        }
                      }
                      return SizedBox();
                    },
                  ),
                  const BackgroundImageWidget(),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
