import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/core/constants/asset_constants.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/features/auth/presentation/bloc/auth_block.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final int splashDelay = 25000;

  @override
  void initState() {
    context.read<AuthenticationBloc>().add(AppStarted());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listener: (context, state) {
        if (state is FirstTimeAppLogin) {
          startTimer(RouterPath.termsConfirm);
        } else if (state is NotFirstTimeAppOpened) {
          startTimer(RouterPath.login);
        } else if (state is UserAuthenticated) {
          startTimer(RouterPath.home);
        }
      },
    );
  }

  void startTimer(path) {
    Future.delayed(Duration(milliseconds: splashDelay), () {
      context.pushNamed(path);
    });
  }
}
