import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/connectivity/connectivity_bloc.dart';
import 'package:winpark/blocks/connectivity/connectivity_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/widgets/custom_button.dart';

import '../../../../core/constants/text_constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isFocused = false;
  String phoneNumber = '';

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
    _focus.removeListener(_onFocusChange);
    _focus.dispose();
  }

  void _onFocusChange() {
    debugPrint("Focus: ${_focus.hasFocus.toString()}");

    _isFocused = _focus.hasFocus;
  }

  void _showNoInternetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('No Internet Connection'),
        content: const Text('Please check your internet connection.'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<AuthenticationBloc, AuthenticationState>(
              listener: (context, state) {
            if (state is AuthStateInit) {
              const CircularProgressIndicator(
                color: background_black,
              );
            } else {
              context.pushNamed(RouterPath.verifyOtp,
                  extra: {"from": RouterPath.login, "phone": _controller.text});
            }
          }),
          BlocListener<ConnectivityBloc, ConnectivityState>(
            listener: (context, state) {
              print(state);
              if (state is ConnectivityFailure) {
                _showNoInternetDialog(context);
              }
            },
          ),
        ],
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AssetsConstants.homeBgm),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 50),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AssetsConstants.logo,
                            height: 100, color: green_light),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contin,
                            style: TextStyle(
                              color: booking_white,
                              fontSize: 20.0,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          Text(
                            login,
                            style: TextStyle(
                              color: booking_white,
                              fontSize: 30.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20.0),
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        focusNode: _focus,
                        controller: _controller,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                          color: Theme.of(context).textTheme.bodySmall!.color,
                        ),
                        keyboardType: TextInputType.phone,
                        textAlign: TextAlign.start,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          //labelText: 'Phone Number',
                          floatingLabelBehavior: FloatingLabelBehavior.always,

                          label: const Text(phonenumber),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child:
                                      Image.asset(AssetsConstants.indian_flag),
                                ),
                                const SizedBox(width: 10),
                                const Text(
                                  "+91",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: background_black,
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
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                            borderSide: const BorderSide(
                                color: booking_grey, width: 2.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                            borderSide: const BorderSide(
                                color: booking_green, width: 2.0),
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                            borderSide: const BorderSide(
                                color: booking_grey, width: 2.0),
                          ),
                        ),
                        onTap: () {},
                        onChanged: (value) {
                          setState(() {
                            phoneNumber = value;
                          });
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your phone number';
                          } else if (value.length != 10) {
                            return 'Phone number must be 10 digits';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    CustomButton(
                      // disabled: _controller.text.length != 10,
                      shape: ButtonShape.rounded,
                      color: booking_green,
                      text: logn,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthenticationBloc>().add(
                                LoginEvent(phoneNumber, () {
                                  context.pushNamed(RouterPath.verifyOtp,
                                      extra: {
                                        "from": RouterPath.login,
                                        "phone": _controller.text
                                      });
                                }),
                              );
                        }
                      },
                      height: 44,
                      textColor: booking_white,
                    ),
                    const SizedBox(height: 16.0),
                    const Text(or),
                    const SizedBox(height: 16.0),
                    CustomButton(
                      shape: ButtonShape.rounded,
                      color: booking_white,
                      text: continueWithGoogle,
                      iconPath: AssetsConstants.google,
                      onPressed: () {},
                      height: 44,
                      textColor: booking_grey,
                    ),
                    const SizedBox(height: 16.0),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(RouterPath.userRegister);
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            dontHaveAccount,
                            style: TextStyle(
                              color: booking_grey,
                            ),
                          ),
                          Text(
                            register,
                            style: TextStyle(
                              color: booking_green,
                            ),
                          )
                        ],
                      ),
                    ),
                    // const SizedBox(height: 20.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
