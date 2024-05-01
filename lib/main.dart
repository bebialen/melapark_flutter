import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_bloc.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_event.dart';
import 'package:winpark/blocks/prebook_timing/prebook_timing_bloc.dart';
import 'package:winpark/blocks/prebook_timing/prebook_timing_event.dart';

import 'package:winpark/config/theme/app_themes.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/injection_container.dart';
import 'package:winpark/config/route/route_config.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/blocks/notification/remote_notification_event.dart';
import 'package:winpark/screens/notificationpage.dart';
import 'package:winpark/injection_container.dart';
import 'blocks/bookings/remote_bookings_bloc.dart';
import 'blocks/getcompanydetails/remote_getcompanydetails_bloc.dart';
import 'blocks/getcompanydetails/remote_getcompanydetails_event.dart';
import 'blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import 'blocks/getenterprisedetails/remote_getenterprisedetails_event.dart';
import 'blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import 'blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import 'blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import 'blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'blocks/getparkingspaceDetails/remote_getparkingslist_event.dart';
import 'blocks/location/location_services_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_event.dart';
import 'screens/current_bookings.dart';
import 'screens/parkingspaces.dart';
import 'blocks/notification/remote_notification_bloc.dart';
import 'blocks/notification/remote_notification_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_event.dart';
import 'blocks/savevehicledetails/remote_savevehicledetails_bloc.dart';
import 'blocks/savevehicledetails/remote_savevehicledetails_event.dart';

import '../blocks/pastbooking/remote_pastbooking_event.dart';
import '../blocks/pastbooking/remote_pastbookings_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  // WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) => AuthenticationBloc(sl.get()),
      ),

      BlocProvider<AuthenticationBloc>(create: (context) => sl()),
      BlocProvider<RemoteParkingspacesBloc>(
          create: (context) => sl()..add(const GetParkingspaces())),
      BlocProvider<RemoteBookingsBloc>(
          create: (context) => sl()..add(const GetBookings())),
      BlocProvider<RemoteNotificationBloc>(
          create: (context) => sl()..add(const GetNotification())),
      BlocProvider<LocationServiceBloc>(
          create: (context) => sl<LocationServiceBloc>()),
      BlocProvider<RemoteGetProfileDetailsBloc>(
          create: (context) => sl()..add(const getProfileDetails())),
      BlocProvider<RemotePastBookingsBloc>(
          create: (context) => sl()..add(const GetPastBookings())),
      BlocProvider<RemoteGetOrgDetailsBloc>(
          create: (context) => sl()..add(const getOrgDetails())),
      BlocProvider<RemoteGetCompanyDetailsBloc>(
          create: (context) => sl()..add(const getCompanyDetails())),
      BlocProvider<RemoteGetEnterpriseDetailsBloc>(
          create: (context) => sl()..add(const getEnterpriseDetails())),

      BlocProvider<PrebookDetailsBloc>(
          create: (context) => sl()..add(const GetPrebookDetails())),
      BlocProvider<PrebookTimingBloc>(
          create: (context) => sl()..add(const GetPrebookTiming())),
      BlocProvider<RemoteGetVehicleDetailsBloc>(
          create: (context) => sl()..add(const getVehicleDetails())),
      BlocProvider<RemoteChangeVehicleDetailsBloc>(
          create: (context) => sl()..add(const changeVehicleDetails())),
      BlocProvider<RemoteGetParkingsListBloc>(
          create: (context) => sl()..add(const GetParkingsList()))

      // BlocProvider<RemotePastBookingsBloc>(
      //     create: (context) => sl()..add(const GetPastBookings())),
      // BlocProvider<PrebookDetailsBloc>(
      //     create: (context) => sl()..add(const GetPrebookDetails())),
      // BlocProvider<PrebookTimingBloc>(
      //     create: (context) => sl()..add(const GetPrebookTiming())),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme(),
      title: "Win Park",
      routerConfig: routerConfig,
      // home: DefaultTabController(
      //   length: 3,
      //   child: Scaffold(
      //     //appBar: AppBarBuilder.buildAppBar(context), // Pass context if required
      //     body: const TabBarView(
      //       children: [
      //         // Adjust widgets according to the number of tabs
      //         Parkingspaces(),
      //         DailyBookings(),
      //         NotificationPage(),
      //       ],
      //     ),
      //     bottomNavigationBar: TabBar(
      //       tabs: [
      //         const Tab(icon: Icon(Icons.home)),
      //         Tab(
      //           icon: Builder(
      //             builder: (context) {
      //               final TabController tabController =
      //                   DefaultTabController.of(context);
      //               final bool isSelected = tabController.index == 1;
      //               // Apply color filter to the image based on whether the tab is selected
      //               return SvgPicture.asset(
      //                 'assets/images/icon_booking_new.svg',
      //                 width: 24,
      //                 height: 24,
      //                 // ignore: deprecated_member_use
      //                 color: isSelected ? Colors.green : Colors.black,
      //                 // ignore: deprecated_member_use
      //                 colorBlendMode: BlendMode.modulate,
      //               );
      //             },
      //           ),
      //         ),
      //         const Tab(icon: Icon(Icons.notification_add_rounded)),
      //       ],
      //       indicatorSize: TabBarIndicatorSize.tab,
      //       indicatorPadding: EdgeInsets.symmetric(horizontal: 16.0),
      //       unselectedLabelColor: Colors.black,
      //       // Set the selected (active) icon color to green
      //       labelColor: Colors.green,
      //     ),
      //   ),
      // ),
    );
  }
}
