import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final int splashDelay = 1000;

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
        } else if (state is UserAuthenticated) {
          //startTimer(RouterPath.home);
        } else if (state is UserNotAuthenticated) {
          //startTimer(RouterPath.login);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AssetsConstants.homeBgm),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned.fill(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Center(
                        child: Image.asset(
                          AssetsConstants.logo,
                          width: MediaQuery.of(context).size.width*0.3, // Adjust size as needed
                          height: MediaQuery.of(context).size.width*0.3, // Adjust size as needed
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 20.0),
                      child: Text(
                        "Powered By Elvicto",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 1.0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                )
            ),
          ],
        ),
      ),

    );
  }

  void startTimer(path) {
    Future.delayed(Duration(milliseconds: splashDelay), () {
      context.go(path);
    });
  }
}

