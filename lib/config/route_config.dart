import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/features/auth/presentation/pages/non_authenticated_wrapper.dart';
import 'package:winpark/features/auth/presentation/pages/request_otp_page.dart';
import 'package:winpark/features/auth/presentation/pages/verify_otp_page.dart';
import 'package:winpark/home.dart';

bool isLoggedIn = false;
final GoRouter routerConfig = GoRouter(
  routes: <RouteBase>[
    if (!isLoggedIn) ...[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          // Redirect to non-authenticated routes if not logged in
          return const NonAuthenticatedWrapper();
        },
        routes: <RouteBase>[
          GoRoute(
            path: 'non-auth',
            builder: (BuildContext context, GoRouterState state) {
              return const RequestOtpPage();
            },
            routes: [
              GoRoute(
                path: 'verify-otp',
                builder: (BuildContext context, GoRouterState state) {
                  return const VerifyOtpPage();
                },
              ),
            ],
          ),
        ],
      ),
    ],
    if (isLoggedIn) ...[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          // Show authenticated home screen if logged in
          return const Home();
        },
      ),
    ],
  ],
);
