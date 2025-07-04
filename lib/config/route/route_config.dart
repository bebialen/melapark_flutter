import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/blocks/changevehicledetails/remote_changevehicledetails_bloc.dart';
import 'package:parkochi/blocks/changevehicledetails/remote_changevehicledetails_event.dart';
import 'package:parkochi/blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
import 'package:parkochi/blocks/location/location_services_bloc.dart';
import 'package:parkochi/blocks/location/location_services_event.dart';
import 'package:parkochi/blocks/map_switch_block/map_switch_block.dart';
import 'package:parkochi/blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:parkochi/blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/features/auth/presentation/bloc/auth_block.dart';
import 'package:parkochi/features/auth/presentation/pages/app_intro_screen.dart';
import 'package:parkochi/features/auth/presentation/pages/login_screen.dart';
import 'package:parkochi/features/auth/presentation/pages/terms_conditions_accept_screen.dart';
import 'package:parkochi/features/auth/presentation/pages/terms_conditions_screen.dart';
import 'package:parkochi/features/auth/presentation/pages/user_register_screen.dart';
import 'package:parkochi/features/auth/presentation/pages/verify_otp_page.dart';
import 'package:parkochi/home.dart';
import 'package:parkochi/injection_container.dart';
import 'package:parkochi/models/GetProfileDetails.dart' as OrgDetails;
import 'package:parkochi/models/booking_model.dart';
import 'package:parkochi/screens/ValueAddedServices/busRoutes.screen.dart';
import 'package:parkochi/screens/editorgdetails.dart';
import 'package:parkochi/screens/changevehicles_screen.dart';
import 'package:parkochi/screens/google_map_screen.dart';
import 'package:parkochi/widgets/dummy_parkingspace_widget/dummy_parkingspace_screen.dart';
import 'package:parkochi/widgets/screen_widgets/BookNow&Booklater/bookingpage_screen.dart';
import 'package:parkochi/widgets/screen_widgets/TicketPage/ticketpage_screen.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/profile_edit_screen.dart';

import '../../screens/current_bookings.dart';
import '../../screens/myprofile_screen.dart';
import '../../widgets/SupportScreen.dart';
import '../../widgets/screen_widgets/BookingExtend/booking_extend_screen.dart';
import '../../widgets/screen_widgets/my_profile_screen/aboutpage.dart';
import '../../widgets/screen_widgets/my_profile_screen/mybookingpage.dart';
import '../../widgets/screen_widgets/my_profile_screen/personal_info_edit_page/Update_phonenumber_page/Update_phonenumber_screen.dart';
import '../../widgets/screen_widgets/searchbuttonorg.dart';
import '../../widgets/screen_widgets/searchbuttonorgb.dart';

bool isLoggedIn = false;
bool isFirstTimeOpen = true;

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

GoRouter generateRouteConfig(AuthenticationState authState) {
  if (authState is FirstTimeAppLogin) {
    return getRouterConfigWithInitial(RouterPath.init);
  }
  if (authState is NotFirstTimeAppOpened) {
    return getRouterConfigWithInitial(RouterPath.login);
  }
  if (authState is AfterSignedOut || authState is MaxLoginAttemptsExceeded) {
    return getRouterConfigWithInitial(RouterPath.login);
  }
  if (authState is AuthRegistered) {
    return getRouterConfigWithInitial(RouterPath.login);
  }
  if (authState is AuthOtpVerified) {
    return getRouterConfigWithInitial(RouterPath.home);
  }
  if (authState is UserAuthenticated) {
    return getRouterConfigWithInitial(RouterPath.home);
  }
  return getRouterConfigWithInitial(RouterPath.init);
}



GoRouter getRouterConfigWithInitial(String initialRoute) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: initialRoute,
    routes: [
      GoRoute(
        path: RouterPath.init,
        name: RouterPath.init,
        builder: (context, state) => const TermsConditonAcceptScreen(),
      ),
      GoRoute(
        path: RouterPath.termsConfirm,
        name: RouterPath.termsConfirm,
        builder: (context, state) => const TermsConditonAcceptScreen(),
      ),
      GoRoute(
        path: RouterPath.intro,
        name: RouterPath.intro,
        builder: (context, state) => const AppIntroScreen(),
      ),
      GoRoute(
        path: RouterPath.termsNConditions,
        name: RouterPath.termsNConditions,
        builder: (context, state) => const TermsConditionsScreen(),
      ),
      GoRoute(
        path: RouterPath.login,
        name: RouterPath.login,
        builder: (context, state) => const LoginScreen(),
        routes: [
          GoRoute(
            path: RouterPath.userRegister,
            name: RouterPath.userRegister,
            builder: (context, state) => const UserRegistrationScreen(),
          ),
          GoRoute(
            path: RouterPath.verifyOtp,
            name: RouterPath.verifyOtp,
            builder: (context, state) => VerifyOtpPage(
              extraData: state.extra as Map<String, dynamic>?,
            ),
          ),
        ],
      ),

      // GoRoute(
      //   path: RouterPath.home,
      //   name: RouterPath.home,
      //   builder: (context, state) => BlocBuilder<MapSwitchBloc, bool>(
      //     builder: (context, showmap) {
      //       final extraData = state.extra as Map<String, dynamic>?;
      //       final initialScreenIndex = extraData?['initialScreenIndex'] ?? 0;
      //       print("########${initialScreenIndex}");
      //       return BlocProvider(
      //           create: (_) => LocationServiceBloc()
      //             ..add(RequestLocationPermission())
      //             ..add(EnableLocationService()),
      //           child: showmap
      //               ? const MapScreen()
      //               : DefaultTabController(
      //             length: 4,
      //             child: Home(
      //               initialIndex: initialScreenIndex,
      //             ),
      //             initialIndex: initialScreenIndex,
      //           ));
      //       // if (showmap) {
      //       //   return MapScreen();
      //       // } else {
      //       //   return const DefaultTabController(
      //       //     length: 4, // The number of tabs
      //       //     child: Home(),
      //       //   );
      //       // }
      //     },
      //   ),
      // ),


      GoRoute(
        path: RouterPath.home,
        name: RouterPath.home,
        builder: (context, state) => BlocBuilder<MapSwitchBloc, bool>(
          builder: (context, showmap) {
            final extraData = state.extra as Map<String, dynamic>?;
            final initialScreenIndex = extraData?['initialScreenIndex'] ?? 0;
            return BlocProvider(
                create: (_) => LocationServiceBloc()
                  ..add(RequestLocationPermission())
                  ..add(EnableLocationService()),
                child: DefaultTabController(
                  length: 4,
                  child: Home(
                    showMap: showmap,
                    initialIndex: initialScreenIndex,
                  ),
                  initialIndex: initialScreenIndex,
                ));
            // if (showmap) {
            //   return MapScreen();
            // } else {
            //   return const DefaultTabController(
            //     length: 4, // The number of tabs
            //     child: Home(),
            //   );
            // }
          },
        ),
      ),

      GoRoute(
          path: RouterPath.editProfile,
          name: RouterPath.editProfile,
          //so we need user profile model as an argument
          // builder: (context, state) => ProfileEditWidget(userProfile: ,)),
          builder: (context, state) => ProfileEditWidget(
                userProfile: state.extra as OrgDetails.UserProfile,
              )),

      GoRoute(
          path: RouterPath.profileScreen,
          name: RouterPath.profileScreen,
          //so we need user profile model as an argument
          // builder: (context, state) => ProfileEditWidget(userProfile: ,)),
          builder: (context, state) => ProfilePage()),

      // editProfilePage

      GoRoute(
          path: RouterPath.editProfilePage,
          name: RouterPath.editProfilePage,


          //so we need user profile model as an argument
          builder: (context, state) => ProfileEditWidget()),

      GoRoute(
          path: RouterPath.supportScreen,
          name: RouterPath.supportScreen,
          builder: (context, state) => SupportScreen()),

      GoRoute(
          path: RouterPath.aboutPage,
          name: RouterPath.aboutPage,
          builder: (context, state) => AboutPage()),



      GoRoute(
          path: RouterPath.myBookingList,
          name: RouterPath.myBookingList,
          builder: (context, state) => MyBookinglist()),

      GoRoute(
          path: RouterPath.updatePhone,
          name: RouterPath.updatePhone,
          builder: (context, state) =>  UpdatePhoneNumberScreen(phone: state.uri.queryParameters['phone'] ?? "")),

      GoRoute(
          path: RouterPath.editVehicle,
          name: RouterPath.editVehicle,
          builder: (context, state) => MultiBlocProvider(providers: [
            BlocProvider<RemoteSaveVehicleDetailsBloc>(
                create: (context) => sl()),
            BlocProvider<RemoteDeleteVehicleDetailsBloc>(
                create: (context) => sl()),
            BlocProvider<RemoteChangeVehicleDetailsBloc>(
                create: (context) =>
                sl()..add(const changeVehicleDetails())),
          ], child: const ChangeVehicleDetailsPage())),

      GoRoute(
          path: RouterPath.searchpage,
          name: RouterPath.searchpage,
          builder: (context, state) => const SearchBarApp()),

      GoRoute(
          path: RouterPath.searchpageb,
          name: RouterPath.searchpageb,
          builder: (context, state) => const SearchOrganizations()),

      // GoRoute(
      //     path: RouterPath.searchpageb,
      //     name: RouterPath.searchpageb,
      //     builder: (context, state) => SearchFilterTextFormField()),

      // dummy page
      GoRoute(
        path: RouterPath.parkingsLists,
        name: RouterPath.parkingsLists,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?; // Handle null safety
          final org = extra?['organization'] as Organization;
          final isLocation = extra?['isLocation'] as bool;

          return DummyParkingspaceScreen(
            organization: org,
            isLocation: isLocation,
          );
          // return DummyParkingspaceScreen(organization: org,);
        },
      ),

      //     path: RouterPath.editProfile,
      //     builder: (context, state) => const ChangeProfileScreen()),
      // GoRoute(
      //   name: RouterPath.parkingSpace,
      //   path: RouterPath.parkingSpace,
      //   builder: (context, state) {
      //     Organization org = state.extra as Organization;
      //     return DummyParkingspaceScreen(
      //         organization: org,
      //         orgname: state.uri.queryParameters['orgName'] ?? "");
      //   },
      // ),
      GoRoute(
        name: RouterPath.bookingPage,
        path: RouterPath.bookingPage,
        builder: (context, state) {
          return BookingPage(
              parkingSpaceId: state.uri.queryParameters['parkingSpaceId'] ?? "",
              parkingSpaceName: state.uri.queryParameters['parkingSpaceName'] ?? "",
              vehicleType: state.uri.queryParameters['vehicleType'] != null ? List<String>.from(state.uri.queryParametersAll['vehicleType']!) : [],
              cancellation: state.uri.queryParameters['cancellation'] ?? "");
        },
      ),
      GoRoute(
          name: RouterPath.orgDetails,
          path: RouterPath.orgDetails,
          builder: (context, state) => MultiBlocProvider(providers: [
            BlocProvider<RemoteSaveOrgDetailsBloc>(
                create: (context) => sl()),
            BlocProvider<RemoteDeleteOrgDetailsBloc>(
                create: (context) => sl()),
          ], child: const EditOrgDetailsPage())),

      GoRoute(
          name: RouterPath.DailyBookings,
          path: RouterPath.DailyBookings,
          builder: (context, state) => const DailyBookings()),

      GoRoute(
          name: RouterPath.ticketPage,
          path: RouterPath.ticketPage,
          builder: (context, state) {
            return TicketPageScreen(
              bookingId: state.uri.queryParameters['bookingId'] ?? "",
              isCancelled: state.uri.queryParameters['isCancelled'] == 'true',
              isExtend: state.uri.queryParameters['isExtend'] == 'true',
              allowPopup: state.uri.queryParameters['allowPopup'] ?? 'false',
            );
          }
      ),

     // VALUE ADDED SERVICES
      GoRoute(
          path: RouterPath.busRoutesScreen,
          name: RouterPath.busRoutesScreen,
          builder: (context, state) => BusRoutePage()),

      GoRoute(
        name: RouterPath.bookingExtendPage,
        path: RouterPath.bookingExtendPage,
        builder: (context, state) {
          return BookingExtendPage(
              bookingId: state.uri.queryParameters['bookingId'] ?? "",
              parkingSpaceName: state.uri.queryParameters['parkingSpaceName'] ?? "",
              cancellation: state.uri.queryParameters['cancellation'] ?? "");

        },
      ),
    ],
  );
}