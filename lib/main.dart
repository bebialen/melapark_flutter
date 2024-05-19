import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/connectivity/connectivity_bloc.dart';
import 'package:winpark/blocks/connectivity/connectivity_state.dart';
import 'package:winpark/blocks/getBookingExtendDetail/booking_extend_details_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/payment/booking_cancel/payment_cancel_bloc.dart';
import 'package:winpark/blocks/payment/booking_cancel/payment_cancel_event.dart';
import 'package:winpark/blocks/payment/booking_confirm/payment_confirm_bloc.dart';
import 'package:winpark/blocks/payment/booking_started/payment_started_bloc.dart';
import 'package:winpark/blocks/payment/booking_started/payment_started_event.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_bloc.dart';

import 'package:winpark/blocks/prebook_timing/prebook_timing_bloc.dart';
import 'package:winpark/blocks/prebook_timing/prebook_timing_event.dart';
import 'package:winpark/blocks/refundRequested/refundRequested_bloc.dart';
import 'package:winpark/blocks/sendOtp_bloc/sendOtp_bloc.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_bloc.dart';

import 'package:winpark/config/theme/app_themes.dart';

import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/features/auth/presentation/bloc/register_bloc.dart';
import 'package:winpark/injection_container.dart';
import 'package:winpark/config/route/route_config.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/blocks/notification/remote_notification_event.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/screens/screen_wrapper.dart';

import 'blocks/bookings/remote_bookings_bloc.dart';
import 'blocks/changevehicledetails/remote_changevehicledetails_bloc.dart';
import 'blocks/changevehicledetails/remote_changevehicledetails_event.dart';
import 'blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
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
import 'blocks/payment/extend_cancel/paymentextend_cancel_bloc.dart';
import 'blocks/payment/extend_confirm/paymentextend_confirm_bloc.dart';
import 'blocks/payment/extend_started/paymentextend_started_bloc.dart';
import 'blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'blocks/prebook_detials/prebook_details_event.dart';

import 'blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import 'screens/current_bookings.dart';
import 'screens/parkingspaces.dart';
import 'blocks/notification/remote_notification_bloc.dart';
import 'blocks/notification/remote_notification_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_event.dart';

import '../blocks/pastbooking/remote_pastbooking_event.dart';
import '../blocks/pastbooking/remote_pastbookings_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<ConnectivityBloc>(
        create: (context) => ConnectivityBloc(Connectivity()),
      ),

      BlocProvider<AuthenticationBloc>(create: (context) => sl()),
      BlocProvider<RegistrationBloc>(create: (context) => sl()),

      BlocProvider<RemoteParkingspacesBloc>(create: (context) => sl()),
      BlocProvider<RemoteBookingsBloc>(
          create: (context) => sl()..add(const GetBookings())),

      BlocProvider<RemoteParkingspacesBloc>(create: (context) => sl()),
      BlocProvider<BookingConfirmBloc>(create: (context) => sl()),

      BlocProvider<RemoteNotificationBloc>(
          create: (context) => sl()..add(const GetNotification())),
      BlocProvider<RemoteGetProfileDetailsBloc>(
          create: (context) => sl()..add(const getProfileDetails())),
      BlocProvider<RemotePastBookingsBloc>(
          create: (context) => sl()..add(const GetPastBookings())),
      BlocProvider<RemoteGetOrgDetailsBloc>(
          create: (context) => sl()..add(const getOrgDetails())),
      BlocProvider<RemoteGetCompanyDetailsBloc>(create: (context) => sl()),
      BlocProvider<RemoteGetEnterpriseDetailsBloc>(
          create: (context) => sl()..add(const GetEnterpriseDetails())),
      BlocProvider<RemoteSaveOrgDetailsBloc>(create: (context) => sl()),
      BlocProvider<RemoteDeleteOrgDetailsBloc>(create: (context) => sl()),
      BlocProvider<RemoteSendOtpBloc>(create: (context) => sl()),
      BlocProvider<RemoteUpdatePhoneNumberBloc>(create: (context) => sl()),

      BlocProvider<PrebookDetailsBloc>(create: (context) => sl()),
      BlocProvider<PrebookTimingBloc>(
          create: (context) => sl()..add(const GetPrebookTiming())),
      BlocProvider<RemoteGetVehicleDetailsBloc>(
          create: (context) => sl()..add(const getVehicleDetails())),
      // BlocProvider<RemoteChangeVehicleDetailsBloc>(
      //     create: (context) => sl()..add(const changeVehicleDetails())),
      BlocProvider<RemoteSaveVehicleDetailsBloc>(create: (context) => sl()),
      BlocProvider<RemoteDeleteVehicleDetailsBloc>(create: (context) => sl()),
      // BlocProvider<RemoteSaveVehicleDetailsBloc>(
      //     create: (context) => sl()..add( saveVehicleDetails())),
      BlocProvider<RemoteChangeVehicleDetailsBloc>(
          create: (context) => sl()..add(const changeVehicleDetails())),
      // BlocProvider<RemoteGetParkingsListBloc>(
      //     create: (context) => sl()..add(const GetParkingsList())),
      BlocProvider<RemoteGetParkingsListBloc>(create: (context) => sl()),
      BlocProvider<PrebookDetailsBloc>(
          create: (context) =>
              sl()..add(GetPrebookDetails(parkingSpaceId: ''))),
      BlocProvider<BookingStartedBloc>(create: (context) => sl()),
      BlocProvider<RemoteBookingsBloc>(
          create: (context) => sl()..add(const GetBookings())),

      BlocProvider<BookingCancelBloc>(create: (context) => sl()),
      BlocProvider<RefundRequestedBloc>(create: (context) => sl()),

      BlocProvider<ExtendbookDetailsBloc>(create: (context) => sl()),
      BlocProvider<BookingExtendStartedBloc>(create: (context) => sl()),
      BlocProvider<BookingExtendConfirmBloc>(create: (context) => sl()),
      BlocProvider<BookingExtendCancelBloc>(create: (context) => sl()),

      // BlocProvider<PrebookDetailsBloc>(
      //     create: (context) => sl()..add(const GetPrebookDetails())),
      // BlocProvider<PrebookTimingBloc>(
      //     create: (context) => sl()..add(const GetPrebookTiming())),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    context.read<AuthenticationBloc>().add(AppStarted());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      buildWhen: (previousState, state) {
        if (state is AuthOtpVerificationFailed) {
          return false;
        }
        return true;
      },
      builder: (_, state) {
        final router = generateRouteConfig(state);
        return MaterialApp.router(
          routerConfig: router,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.theme(),
          title: "Win Park",
          builder: (context, child) {
            return ScreenWrapper(child: child!);
          },
        );
      },
    );
  }
}
