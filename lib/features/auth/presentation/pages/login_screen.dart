import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/widgets/custom_button.dart';
import 'package:winpark/widgets/notification.dart';

import '../../../../core/constants/text_constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is AuthStateInit) {
            const CircularProgressIndicator(
              color: Colors.black87,
            );
          } else {
            context.pushNamed(RouterPath.verifyOtp,
                extra: {"from": RouterPath.login, "phone": _controller.text});
          }
        },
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
                            height: 100, color: const Color(0xffADDE8C)),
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
                              color: Colors.white,
                              fontSize: 20.0,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          Text(
                            login,
                            style: TextStyle(
                              color: Colors.white,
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
                color: Colors.white,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      focusNode: _focus,
                      controller: _controller,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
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
                                child: Image.asset(AssetsConstants.indian_flag),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                "+91",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              )
                            ],
                          ),
                        ),
                        prefixStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide:
                              const BorderSide(color: booking_grey, width: 2.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide: const BorderSide(
                              color: booking_green, width: 2.0),
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide:
                              const BorderSide(color: booking_grey, width: 2.0),
                        ),
                      ),
                      onTap: () {},
                      onChanged: (value) {
                        setState(() {
                          phoneNumber = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16.0),
                    CustomButton(
                      shape: ButtonShape.rounded,
                      color: const Color(0xff3E7C0F),
                      text: logn,
                      onPressed: () {
                        context.read<AuthenticationBloc>().add(
                              LoginEvent(phoneNumber, () {
                                context.pushNamed(RouterPath.verifyOtp, extra: {
                                  "from": RouterPath.login,
                                  "phone": _controller.text
                                });
                              }),
                            );
                      },
                      height: 44,
                      textColor: Colors.white,
                    ),
                    const SizedBox(height: 16.0),
                    const Text(or),
                    const SizedBox(height: 16.0),
                    CustomButton(
                      shape: ButtonShape.rounded,
                      color: Colors.white,
                      text: continueWithGoogle,
                      iconPath: AssetsConstants.google,
                      onPressed: () {},
                      height: 44,
                      textColor: Colors.grey,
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
