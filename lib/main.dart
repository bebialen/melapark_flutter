import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:winpark/config/theme/app_themes.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:winpark/blocks/notification/remote_notification_event.dart';
import 'package:winpark/screens/notificationpage.dart';
import 'package:winpark/widgets/appbar_widgets/AppBarBuilder.dart';
import 'package:winpark/widgets/ScreenBlocBuilder.dart';
import 'package:winpark/injection_container.dart';
import 'blocks/bookings/remote_bookings_bloc.dart';
import 'blocks/location/location_services_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_event.dart';
import 'screens/current_bookings.dart';
import 'screens/parkingspaces.dart';
import 'blocks/notification/remote_notification_bloc.dart';

Future<void> main() async {
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RemoteParkingspacesBloc>(
            create: (context) => sl()..add(const GetParkingspaces())),
        BlocProvider<RemoteBookingsBloc>(
            create: (context) => sl()..add(const GetBookings())),
        BlocProvider<RemoteNotificationBloc>(
            create: (context) => sl()..add(const GetNotification())),
        BlocProvider<LocationServiceBloc>(
            create: (context) => sl<LocationServiceBloc>())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: theme(),
        home: DefaultTabController(
          length: 3,
          child: Scaffold(
            //appBar: AppBarBuilder.buildAppBar(context), // Pass context if required
            body: const TabBarView(
              children: [
                // Adjust widgets according to the number of tabs
                Parkingspaces(),
                DailyBookings(),
                NotificationPage(),
              ],
            ),
            bottomNavigationBar: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home)),
                Tab(
                  icon: Builder(
                    builder: (context) {
                      final TabController? tabController =
                          DefaultTabController.of(context);
                      final bool isSelected = tabController?.index == 1;
                      // Apply color filter to the image based on whether the tab is selected
                      return SvgPicture.asset(
                        'assets/images/icon_booking_new.svg',
                        width: 24,
                        height: 24,
                        color: isSelected ? Colors.green : Colors.black,
                        colorBlendMode: BlendMode.modulate,
                      );
                    },
                  ),
                ),
                Tab(icon: Icon(Icons.notification_add_rounded)),
              ],
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: EdgeInsets.symmetric(horizontal: 16.0),
              unselectedLabelColor: Colors.black,
              // Set the selected (active) icon color to green
              labelColor: Colors.green,
            ),
          ),
        ),
      ),
    );
  }
}
