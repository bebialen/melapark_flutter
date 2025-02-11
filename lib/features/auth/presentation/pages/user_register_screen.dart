import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/core/constants/asset_constants.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/features/auth/presentation/bloc/register_bloc.dart';
import 'package:parkochi/features/auth/presentation/bloc/register_event.dart';
import 'package:parkochi/features/auth/presentation/bloc/register_state.dart';
import 'package:parkochi/widgets/custom_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/constants/text_constants.dart';

class UserRegistrationScreen extends StatefulWidget {
  const UserRegistrationScreen({super.key});

  @override
  State<UserRegistrationScreen> createState() => _UserRegistrationScreenState();
}

class _UserRegistrationScreenState extends State<UserRegistrationScreen> {
  final TextEditingController _phonecontroller = TextEditingController();
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _fullnamecontroller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isFocused = false;
  String phoneNumber = '', email = '', fullName = '';
  bool _isButtonDisabled = false;

  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+(com|in)$');

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    if (!emailRegex.hasMatch(value)) {
      return AppLocalizations.of(context)!.valEmailReg;
    }
    return null;
  }

  void showPhoneExistDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          surfaceTintColor: booking_white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          content: Text(
            AppLocalizations.of(context)!.registerUserExist,
            style: const TextStyle(
              fontSize: 15,
              fontFamily: 'Montserrat-Regular',
            ),
          ),
          actions: <Widget>[
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: Text(
                  AppLocalizations.of(context)!.no,
                  style: const TextStyle(
                    color: booking_green,
                    fontFamily: 'Montserrat',
                  ),
                ),
              ),
              //     SizedBox(width: 8), // Add some space between buttons
              TextButton(
                onPressed: () {
                  context.goNamed(RouterPath.login);
                },
                child: Text(AppLocalizations.of(context)!.yes,
                    style: TextStyle(
                      color: booking_green,
                      fontFamily: 'Montserrat',
                    )),
              ),
            ])
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Theme.of(context).indicatorColor,
            selectionColor: Theme.of(context).indicatorColor.withOpacity(0.5), // Color of the selected text background
            selectionHandleColor: Theme.of(context).indicatorColor, // Color of the text selection handles
          ),
        ),
    child: Scaffold(
      body: BlocListener<RegistrationBloc, RegistrationState>(
        listener: (context, state) {
          if (state is RegistrationStateInit) {
            const CircularProgressIndicator();
          } else if (state is AuthRegistered) {
            print("the auth is registered");
            context.pushNamed(RouterPath.verifyOtp,
                extra: {"from": RouterPath.userRegister, "phone": phoneNumber});
          } else if (state is AuthRegisterAlreadyExist) {
            showPhoneExistDialog(context);
          }
          else if (state is MaxLoginAttemptsExceeded){

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppLocalizations.of(context)!.maxAttempts),
                duration: const Duration(seconds: 3),
              ),
            );
            setState(() {
              _isButtonDisabled = false;
            });

          }
        },
        child: Stack(


          children: [



            Container(
              child: Stack(
                children: [

                  Opacity(
                    opacity: 0.9,
                    child: ClipPath(
                      clipBehavior: Clip.hardEdge,
                      clipper: WaveClipper(),
                      child: Container(
                        height: 280,
                        color: Theme.of(context).indicatorColor,
                      ),
                    ),
                  ),
                  Opacity(
                    opacity: 0.7,
                    child: ClipPath(
                      clipper: WaveClipper(),
                      child: Container(
                        height: 310,
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                  ),
                  Opacity(
                    opacity: 0.5,
                    child: ClipPath(
                      clipper: WaveClipper(),
                      child: Container(
                        height: 340,
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SingleChildScrollView(
              child: Column(
                children: [
                  // const SizedBox(height: 60.0),
                  Stack(children: [
                    Image.asset(
                      AssetsConstants.logo,
                      height: 200,
                      color: booking_white,
                    ),
                    // Image.asset(
                    //   AssetsConstants.logo,
                    //   height: 75,
                    //   color: booking_white,
                    // ),
                    // Image.asset(
                    //   AssetsConstants.logo,
                    //   height: 75,
                    //   color: booking_white,
                    // ),
                    // Image.asset(
                    //   AssetsConstants.logo,
                    //   height: 75,
                    //   color: booking_white,
                    // ),
                    // Image.asset(
                    //   AssetsConstants.logo,
                    //   height: 75,
                    //   color: booking_white,
                    // ),
                  ]),
                  // const SizedBox(height: 50.0),
                  Center(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Card(
                              elevation: 20.0,
                              shadowColor: Theme.of(context)
                                  .bottomAppBarTheme
                                  .shadowColor,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(18)),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  color:
                                      Theme.of(context).scaffoldBackgroundColor,
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0),
                                // color:
                                //     Theme.of(context).scaffoldBackgroundColor,
                                height: MediaQuery.of(context).size.height *
                                    0.55, // 60% of the screen height
                                width: MediaQuery.of(context).size.width * 0.9,
                                child: Form(
                                  key: _formKey,
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const SizedBox(height: 20.0),
                                        Text(
                                          AppLocalizations.of(context)!.hello,
                                          style: const TextStyle(
                                            color: booking_grey,
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!.reg,
                                          style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontSize: 26.0,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Montserrat'),
                                          overflow: TextOverflow
                                              .ellipsis, // Handle overflow
                                          maxLines:
                                              1, // Ensure the text stays on one line
                                        ),
                                        const SizedBox(height: 15.0),
                                        TextFormField(
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return AppLocalizations.of(
                                                      context)!
                                                  .entPn;
                                            } else if (value.length != 10) {
                                              return AppLocalizations.of(
                                                      context)!
                                                  .pnCheck;
                                            }
                                            return null;
                                          },
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            LengthLimitingTextInputFormatter(
                                                10),
                                          ],
                                          controller: _phonecontroller,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.normal,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                          keyboardType: TextInputType.phone,
                                          textAlign: TextAlign.start,
                                          textAlignVertical:
                                              TextAlignVertical.center,
                                          decoration: InputDecoration(
                                            //labelText: 'Phone Number',
                                            label: !_isFocused
                                                ? Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 24,
                                                        height: 24,
                                                        child: Image.asset(
                                                            AssetsConstants
                                                                .indian_flag),
                                                      ),
                                                      const SizedBox(
                                                        width: 10,
                                                      ),
                                                      Text(
                                                        "+91",
                                                        style: TextStyle(
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color:
                                                              Theme.of(context)
                                                                  .primaryColor,
                                                        ),
                                                      )
                                                    ],
                                                  )
                                                : Text(AppLocalizations.of(
                                                        context)!
                                                    .phonenumber),
                                            prefix: Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 10),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  SizedBox(
                                                    width: 24,
                                                    height: 24,
                                                    child: Image.asset(
                                                        AssetsConstants
                                                            .indian_flag),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    "+91",
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Theme.of(context)
                                                          .primaryColor,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            prefixStyle: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                              color: background_black,
                                            ),
                                            labelStyle:
                                                TextStyle(color: Colors.grey),
                                            floatingLabelStyle:
                                                TextStyle(color: booking_green),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: booking_grey,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Theme.of(context)
                                                      .indicatorColor),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: booking_grey,
                                              ),
                                            ),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _isFocused = true;
                                            });
                                          },
                                          onChanged: (value) {
                                            setState(() {
                                              phoneNumber = value;
                                              _isFocused = value.isNotEmpty;
                                            });
                                          },
                                        ),
                                        const SizedBox(height: 15.0),
                                        TextFormField(
                                          controller: _emailcontroller,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.normal,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          decoration: InputDecoration(
                                            labelText:
                                                AppLocalizations.of(context)!
                                                    .emails,
                                            labelStyle:
                                                TextStyle(color: Colors.grey),
                                            floatingLabelStyle:
                                                TextStyle(color: booking_green),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: booking_grey,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Theme.of(context)
                                                      .indicatorColor),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: booking_grey,
                                              ),
                                            ),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _isFocused = true;
                                            });
                                          },
                                          onChanged: (value) {
                                            setState(() {
                                              email =
                                                  value; // Storing the entered phone number
                                              _isFocused = value.isNotEmpty;
                                            });
                                          },
                                          validator: _validateEmail,
                                        ),
                                        const SizedBox(height: 15.0),
                                        TextFormField(
                                          controller: _fullnamecontroller,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.normal,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(45),
                                              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')), // Apply custom formatter



                                          ],
                                          keyboardType:
                                              TextInputType.text,
                                          decoration: InputDecoration(
                                            labelText:
                                                AppLocalizations.of(context)!
                                                    .fullNames,
                                            labelStyle:
                                                TextStyle(color: Colors.grey),
                                            floatingLabelStyle:
                                                TextStyle(color: booking_green),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: booking_grey,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Theme.of(context)
                                                      .indicatorColor),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _isFocused = true;
                                            });
                                          },
                                          onChanged: (value) {
                                            setState(() {
                                              fullName = value;
                                              _isFocused = value.isNotEmpty;
                                            });
                                          },
                                        ),
                                        const SizedBox(height: 30.0),
                                        CustomButton(
                                          shape: ButtonShape.semiRounded,
                                          color: _isButtonDisabled?Colors.grey:Theme.of(context).shadowColor,
                                          text:
                                              AppLocalizations.of(context)!.reg,
                                          disabled: _isButtonDisabled,
                                          onPressed: () {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              setState(() {
                                                _isButtonDisabled = true;
                                              });

                                              context
                                                  .read<RegistrationBloc>()
                                                  .add(
                                                    UserRegisterEvent(
                                                        phoneNumber,
                                                        fullName,
                                                        email),
                                                  );
                                              Future.delayed(const Duration(seconds: 3), () {
                                                setState(() {
                                                  _isButtonDisabled = false;
                                                });
                                              });
                                            }
                                          },
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.9,
                                          height: 50,
                                          textColor: booking_white,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      Positioned(
        top: 40.0,
        left: 10.0,
        child: IconButton(
          icon: Icon(
            Theme.of(context).platform == TargetPlatform.iOS
                ? CupertinoIcons.back
                : Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.of(context).pop(); // Close the current screen or dialog
          },
        ),
      )

          ],

        ),
      ),
    ),
    );
  }
}

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();

    // Start from the bottom-left corner
    path.lineTo(0, size.height);

    // Create a quadratic Bezier curve for the parabola
    var controlPoint =
        Offset(size.width / 2, size.height - 100); // Top of the parabola
    var endPoint = Offset(size.width, size.height); // Bottom-right corner

    path.quadraticBezierTo(
        controlPoint.dx, controlPoint.dy, endPoint.dx, endPoint.dy);

    path.lineTo(size.width, 0); // Go to the top-right corner
    path.close(); // Close the path to complete the shape

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false; // Return false because the clip does not need to be recalculated
  }
}
