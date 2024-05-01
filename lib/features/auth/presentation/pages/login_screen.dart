import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isFocused = false;
  String phoneNumber = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AssetsConstants.homeBgm),
              fit: BoxFit.fill,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.60,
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
                              "To Continue",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20.0,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Text(
                              "Log In!",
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
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  color: Colors.white,
                  height: MediaQuery.of(context).size.height * 0.40,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextFormField(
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
                          label: !_isFocused
                              ? Row(
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Image.asset(
                                          AssetsConstants.indian_flag),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const Text(
                                      "+91",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    )
                                  ],
                                )
                              : const Text("Phone Number"),
                          prefix: Padding(
                            padding: const EdgeInsets.only(right: 10),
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
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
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
                      const SizedBox(height: 30.0),
                      CustomButton(
                        shape: ButtonShape.rounded,
                        color: const Color(0xff3E7C0F),
                        text: "Login",
                        onPressed: () {
                          context.read<AuthenticationBloc>().add(
                                LoginEvent(phoneNumber),
                              );
                        },
                        width: MediaQuery.of(context).size.width * 0.9,
                        height: 50,
                        textColor: Colors.white,
                      ),
                      const SizedBox(height: 20.0),
                      const Text('or'),
                      const SizedBox(height: 20.0),
                      CustomButton(
                        shape: ButtonShape.rounded,
                        color: Colors.white,
                        text: "Continue with Google",
                        iconPath: AssetsConstants.google,
                        onPressed: () {},
                        width: MediaQuery.of(context).size.width * 0.9,
                        height: 50,
                        textColor: Colors.grey,
                      ),
                      const SizedBox(height: 20.0),
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(RouterPath.userRegister);
                        },
                        child: const Text(
                          "Don't have an account? Register",
                          style: TextStyle(
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
