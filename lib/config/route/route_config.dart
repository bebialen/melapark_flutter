import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/pages/app_intro_screen.dart';
import 'package:winpark/features/auth/presentation/pages/login_screen.dart';
import 'package:winpark/features/auth/presentation/pages/splash_screen.dart';
import 'package:winpark/features/auth/presentation/pages/terms_conditions_accept_screen.dart';
import 'package:winpark/features/auth/presentation/pages/terms_conditions_screen.dart';
import 'package:winpark/features/auth/presentation/pages/user_register_screen.dart';
import 'package:winpark/features/auth/presentation/pages/verify_otp_page.dart';
import 'package:winpark/home.dart';

bool isLoggedIn = false;
bool isFirstTimeOpen = true;

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

final GoRouter routerConfig = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: RouterPath.init,
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
      routes: [
        GoRoute(
          path: 'termsConfirm',
          builder: (context, state) => const TermsConditonAcceptScreen(),
          routes: [
            GoRoute(
              path: 'terms_conditions',
              builder: (context, state) => const TermsConditionsScreen(),
            ),
            GoRoute(
              path: 'intro',
              builder: (context, state) => const AppIntroScreen(),
            ),
          ],
        ),

        GoRoute(
          path: 'login',
          builder: (context, state) => const LoginScreen(),
          routes: [
            GoRoute(
              path: 'userRegister',
              builder: (context, state) => const UserRegistrationScreen(),
            ),
            GoRoute(
              path: 'verifyOtp',
              builder: (context, state) =>  VerifyOtpPage(
                extraData: state.extra as Map<String, dynamic>?,
              ),
            ),
          ],
        ),
      ]
    ),

    GoRoute(
      path: RouterPath.home,
      builder: (context, state) => const Home(),
    ),
  ],
);



