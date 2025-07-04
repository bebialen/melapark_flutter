import 'dart:ui';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:parkochi/blocks/connectivity/connectivity_bloc.dart';
import 'package:parkochi/blocks/getBookingExtendDetail/booking_extend_details_bloc.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkinglist_map_bloc.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:parkochi/blocks/map_switch_block/map_switch_block.dart';
import 'package:parkochi/blocks/payment/booking_cancel/payment_cancel_bloc.dart';
import 'package:parkochi/blocks/payment/booking_confirm/payment_confirm_bloc.dart';
import 'package:parkochi/blocks/payment/booking_started/payment_started_bloc.dart';
import 'package:parkochi/blocks/prebook_detials/prebook_details_bloc.dart';

import 'package:parkochi/blocks/prebook_timing/prebook_timing_bloc.dart';
import 'package:parkochi/blocks/prebook_timing/prebook_timing_event.dart';
import 'package:parkochi/blocks/refundRequested/refundRequested_bloc.dart';
import 'package:parkochi/blocks/sendOtp_bloc/sendOtp_bloc.dart';
import 'package:parkochi/blocks/updatePhoneNumber_bloc/updatePhoneNumber_bloc.dart';
import 'package:parkochi/blocks/verify_otp/verify_otp_block.dart';

import 'package:parkochi/config/theme/app_themes.dart';

import 'package:parkochi/features/auth/presentation/bloc/auth_block.dart';
import 'package:parkochi/features/auth/presentation/bloc/google_register_bloc.dart';
import 'package:parkochi/features/auth/presentation/bloc/register_bloc.dart';
import 'package:parkochi/injection_container.dart';
import 'package:parkochi/config/route/route_config.dart';
import 'package:parkochi/blocks/bookings/remote_booking_event.dart';
import 'package:parkochi/blocks/notification/remote_notification_event.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routeDetails/routeDetails.bloc.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routes/routes.bloc.dart';
import 'package:parkochi/screens/screen_wrapper.dart';

import 'blocks/bookings/remote_bookings_bloc.dart';
import 'blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
import 'blocks/getcompanydetails/remote_getcompanydetails_bloc.dart';
import 'blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import 'blocks/getenterprisedetails/remote_getenterprisedetails_event.dart';
import 'blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import 'blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import 'blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import 'blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'blocks/payment/extend_cancel/paymentextend_cancel_bloc.dart';
import 'blocks/payment/extend_confirm/paymentextend_confirm_bloc.dart';
import 'blocks/payment/extend_started/paymentextend_started_bloc.dart';
import 'blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'blocks/prebook_detials/prebook_details_event.dart';
import 'blocks/notification/remote_notification_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_bloc.dart';
import '../blocks/pastbooking/remote_pastbooking_event.dart';
import '../blocks/pastbooking/remote_pastbookings_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';


import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  // await dotenv.load();
  await initializeDependencies();

  await ScreenUtil.ensureScreenSize();

  // String? debugToken = dotenv.env['FIREBASE_DEBUG_TOKEN'];



  // if ( (kDebugMode || !kReleaseMode)) {
  //   await FirebaseAppCheck.instance.setTokenAutoRefreshEnabled(true);
  //   // You can also set debug token if needed:
  //   // await FirebaseAppCheck.instance.setDebugToken(debugToken);
  // }
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebaseAppCheck.instance.activate(
    androidProvider: kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity,
    appleProvider:kDebugMode?AppleProvider.debug: AppleProvider.appAttest,
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await Future.delayed(Duration(seconds: 3)); // Splash screen duration

  // Initialize Flutter Native Splash (this hides the splash screen)
  // FlutterNativeSplash.remove();
  await dotenv.load(fileName: '.env');
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<ConnectivityBloc>(
        create: (context) => ConnectivityBloc(Connectivity()),
      ),
      BlocProvider<MapSwitchBloc>(
        create: (context) => MapSwitchBloc(false),
      ),
      BlocProvider<AuthenticationBloc>(create: (context) => sl()),
      BlocProvider<VerifyOtpBloc>(create: (context) => sl()),
      BlocProvider<RegistrationBloc>(create: (context) => sl()),
      BlocProvider<GoogleRegistrationBloc>(create: (context) => sl()),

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
      BlocProvider<RemoteGetParkingsListBloc>(create: (context) => sl()),
      BlocProvider<RemoteGetParkingsListMapBloc>(create: (context) => sl()),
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


  BlocProvider<RoutesBloc>(
  create: (context) => sl<RoutesBloc>(),
  ),
  BlocProvider<RouteDetailsBloc>(
  create: (context) => sl<RouteDetailsBloc>()),

      // BlocProvider<PrebookDetailsBloc>(
      //     create: (context) => sl()..add(const GetPrebookDetails())),
      // BlocProvider<PrebookTimingBloc>(
      //     create: (context) => sl()..add(const GetPrebookTiming())),
    ],
    child: const MyApp(),

  ));
}

class MyApp extends StatefulWidget {

  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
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
    final appTheme = AppTheme();
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      buildWhen: (previousState, state) {
        if (state is AuthOtpVerificationFailed ||
            state is SendOtpSuccess ||
            state is SendOtpFailed ||
            state is NoUserExist) {
          return false;
        }
        return true;
      },

      builder: (_, state) {
        final router = generateRouteConfig(state);
        return MaterialApp.router(
          scaffoldMessengerKey: MyApp.scaffoldMessengerKey,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,

          debugShowCheckedModeBanner: false,

          theme: appTheme.theme(),
          darkTheme: appTheme.darkTheme(),
          // themeMode: ThemeMode.system,
          title: "Parkochi",

          builder: (context, child) {
            ScreenUtil.init(context,designSize: const Size(360, 690));

            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler:MediaQuery.of(context).textScaler.clamp(minScaleFactor: 0.8, maxScaleFactor: 1.0)
              ),
              child: ScreenWrapper(child: child!,
                systemLanguage: Localizations.localeOf(context),
              ),

            );
          },
        );
      },
    );
  }
}
