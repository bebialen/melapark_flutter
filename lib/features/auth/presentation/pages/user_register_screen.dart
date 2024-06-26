import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/register_bloc.dart';
import 'package:winpark/features/auth/presentation/bloc/register_event.dart';
import 'package:winpark/features/auth/presentation/bloc/register_state.dart';
import 'package:winpark/widgets/custom_button.dart';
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
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+(com|in)$');

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email address.';
    }
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address with .com or .in domain.';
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
                      color: Theme.of(context).secondaryHeaderColor,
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
    return Scaffold(
      body: BlocListener<RegistrationBloc, RegistrationState>(
        listener: (context, state) {
          if (state is RegistrationStateInit) {
            const CircularProgressIndicator();
          } else if (state is AuthRegistered) {
            context.pushNamed(RouterPath.verifyOtp,
                extra: {"from": RouterPath.userRegister, "phone": phoneNumber});
          } else if (state is AuthRegisterAlreadyExist) {
            showPhoneExistDialog(context);
          }
        },
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AssetsConstants.homeBgm),
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20.0),
                  Image.asset(
                    AssetsConstants.logo,
                    height: 75,
                    color: booking_white,
                  ),
                  const SizedBox(height: 100.0),
                  Center(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Card(
                              elevation: 20.0,
                              shape: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(20.0)),
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0),
                                color:
                                    Theme.of(context).scaffoldBackgroundColor,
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
                                            color:
                                                Theme.of(context).primaryColor,
                                            fontSize: 28.0,
                                            fontWeight: FontWeight.bold,
                                          ),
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
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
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
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                            ),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _isFocused = true;
                                            });
                                          },
                                          onChanged: (value) {
                                            setState(() {
                                              email = value; // Storing the entered phone number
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
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          decoration: InputDecoration(
                                            labelText:
                                                AppLocalizations.of(context)!
                                                    .fullNames,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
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
                                        ),
                                        const SizedBox(height: 30.0),
                                        CustomButton(
                                          shape: ButtonShape.rounded,
                                          color: Theme.of(context).shadowColor,
                                          text:
                                              AppLocalizations.of(context)!.reg,
                                          onPressed: () {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              context
                                                  .read<RegistrationBloc>()
                                                  .add(
                                                    UserRegisterEvent(
                                                        phoneNumber,
                                                        fullName,
                                                        email),
                                                  );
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
          ],
        ),
      ),
    );
  }
}
