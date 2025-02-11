import 'dart:async';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/blocks/verify_otp/verify_otp_block.dart';
import 'package:parkochi/blocks/verify_otp/verify_otp_event.dart';
import 'package:parkochi/blocks/verify_otp/verify_otp_state.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/features/auth/presentation/bloc/auth_block.dart';
import 'package:parkochi/widgets/custom_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class VerifyOtpPage extends StatefulWidget {
  final Map<String, dynamic>? extraData;

  VerifyOtpPage({Key? key, this.extraData}) : super(key: key);

  @override
  _VerifyOtpPageState createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String otp = '';
  int _remainingTime = 60;
  late Timer _timer;
  late AnimationController _controller;
  bool _isButtonDisabled = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _controller = AnimationController(
      duration: const Duration(seconds: 1), // Duration for one rotation
      vsync: this, // This is typically the State object
    )..repeat();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingTime > 0) {
        setState(() {
          _remainingTime--;
        });
      } else {
        _timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _otpController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void successDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        Future.delayed(Duration(milliseconds: 500), () {
          Navigator.of(context).pop(); // Close the dialog
        });
        return Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            padding: EdgeInsets.zero,
            decoration:
                BoxDecoration(color: Theme.of(context).dialogBackgroundColor),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (BuildContext context, Widget? child) {
                          return RotationTransition(
                            turns: _controller,
                            child: const Icon(
                              Icons.refresh, // Icon you want to display
                              color: booking_green, // Color of the icon
                              size: 24, // Size of the icon
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        message,
                        style: TextStyle(color: booking_grey500),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                  // Add some space between the icon and text
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? fromRoute = widget.extraData?['from'];
    final String? phoneNumber = widget.extraData?['phone'];
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, Object) {
        if (didPop) {
          if (fromRoute == RouterPath.login) {
            context.read<AuthenticationBloc>().add(AppStarted());
            print("the from route is ${fromRoute}");
          } else if (fromRoute == RouterPath.userRegister) {
            context.pop();
            print("from route is ${fromRoute}");
          }
        }
      },
      child: Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Theme.of(context).indicatorColor,
            selectionColor: Theme.of(context)
                .indicatorColor
                .withOpacity(0.5), // Color of the selected text background
            selectionHandleColor: Theme.of(context)
                .indicatorColor, // Color of the text selection handles
          ),
        ),
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            surfaceTintColor: booking_white,
            leading: Platform.isIOS
                ? CupertinoNavigationBarBackButton(
                    onPressed: () {
                      if (fromRoute == RouterPath.login) {
                        context.read<AuthenticationBloc>().add(AppStarted());
                        print("Navigating back from: $fromRoute");
                      } else if (fromRoute == RouterPath.userRegister) {
                        context.pop();
                        print("Navigating back from: $fromRoute");
                      } else {
                        context.pop();
                      }
                    },
                  )
                : IconButton(
                    icon: const Icon(Icons.arrow_back, color: booking_green),
                    onPressed: () {
                      if (fromRoute == RouterPath.login) {
                        context.read<AuthenticationBloc>().add(AppStarted());
                        print("Navigating back from: $fromRoute");
                      } else if (fromRoute == RouterPath.userRegister) {
                        context.pop();
                        print("Navigating back from: $fromRoute");
                      } else {
                        context.pop();
                      }
                    },
                  ),
          ),
          body: BlocListener<VerifyOtpBloc, VerifyOtpState>(
            listener: (_context, state) {
              if (state is VerifyOtpInit) {
                setState(() {
                  // _isButtonDisabled =true;
                });
                const CircularProgressIndicator();
              } else if (state is OtpVerified) {
                setState(() {
                  // _isButtonDisabled = true;
                });
                context.go(RouterPath.home);
              } else if (state is OtpVerificationFailed) {
                setState(() {
                  // _isButtonDisabled = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.inOtp),
                    duration: const Duration(seconds: 3),
                  ),
                );
              }
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.verificationCode,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).primaryColor),
                      ),
                      const SizedBox(height: 0),
                      Text(
                        '${AppLocalizations.of(context)!.verificationCodeSent}$phoneNumber',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).primaryColor),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Form(
                          key: _formKey,
                          child: TextFormField(
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(6),
                            ],
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  value.length != 6) {
                                return AppLocalizations.of(context)!.entOtp;
                              }
                              return null;
                            },
                            controller: _otpController,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.normal,
                              color: Theme.of(context).primaryColor,
                            ),
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: AppLocalizations.of(context)!.enterOtp,
                              labelStyle: TextStyle(
                                  color: Colors.grey, fontFamily: 'Segoe UI'),
                              floatingLabelStyle:
                                  TextStyle(color: booking_green),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Theme.of(context).indicatorColor),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Theme.of(context).indicatorColor),
                              ),
                            ),
                            onTap: () {
                              setState(() {
                                //_isFocused = true;
                              });
                            },
                            onChanged: (value) {
                              setState(() {
                                otp = value; // Storing the entered phone number
                                //_isFocused = value.isNotEmpty;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomButton(
                        shape: ButtonShape.semiRounded,
                        disabled: _isButtonDisabled,
                        color: _isButtonDisabled
                            ? Colors.grey
                            : Theme.of(context).splashColor,
                        text: AppLocalizations.of(context)!.verify,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              _isButtonDisabled = true;
                            });

                            context.read<VerifyOtpBloc>().add(
                                  OtpVerifyEvent(
                                      widget.extraData?['phone']!, otp),
                                );

                            // Re-enable the button after 5 seconds
                            Future.delayed(const Duration(seconds: 3), () {
                              setState(() {
                                _isButtonDisabled = false;
                              });
                            });
                          }
                        },
                        width: MediaQuery.of(context).size.width * 0.9,
                        height: 50,
                        textColor: booking_white,
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.only(left: 15, right: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.noOtp, //
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'Segoe UI',
                                  fontWeight: FontWeight.w500,
                                  color:
                                      Theme.of(context).secondaryHeaderColor),
                            ),
                            _remainingTime > 0
                                ? Text(
                                    '${AppLocalizations.of(context)!.resend} $_remainingTime',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Theme.of(context)
                                            .secondaryHeaderColor),
                                  )
                                : GestureDetector(
                                    onTap: () {
                                      // Add your resend OTP logic here
                                      successDialog(
                                          AppLocalizations.of(context)!
                                              .otpResend);
                                      context.read<AuthenticationBloc>().add(
                                            LoginEvent(
                                                widget.extraData?['phone']),
                                          );
                                      setState(() {
                                        _remainingTime = 60;
                                        _startTimer();
                                      });
                                    },
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .resendOtp, //
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Segoe UI',
                                          color: booking_green),
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
