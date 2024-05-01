import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/widgets/custom_button.dart';

class VerifyOtpPage extends StatefulWidget {
  final Map<String, dynamic>? extraData;

  VerifyOtpPage({Key? key, this.extraData}) : super(key: key);

  @override
  _VerifyOtpPageState createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  final TextEditingController _otpController = TextEditingController();
  String otp = '';

  @override
  Widget build(BuildContext context) {
    final String? fromRoute = widget.extraData?['from'];
    final String? phoneNumber = widget.extraData?['phone'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xff3E7C0F)),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: BlocListener<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is AuthStateInit) {
            const CircularProgressIndicator();
          } else {
            if (fromRoute == RouterPath.login) {
              context.go(RouterPath.home);
            } else {
              context.go(RouterPath.login);
            }
          }
        },
        child: Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  const Text(
                    "Verification Code",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54),
                  ),
                  const SizedBox(height: 0),
                  Text(
                    "Enter verification code sent to +91 ${widget.extraData?['phone']}",
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextFormField(
                      controller: _otpController,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
                      ),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Enter OTP',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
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
                  const SizedBox(height: 20),
                  CustomButton(
                    shape: ButtonShape.semiRounded,
                    color: const Color(0xff3E7C0F),
                    text: "Verify",
                    onPressed: () {
                      context.read<AuthenticationBloc>().add(
                            OtpVerifyEvent(widget.extraData?['phone']!, otp),
                          );
                    },
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: 50,
                    textColor: Colors.white,
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Didn't receive OTP?",
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54),
                        ),
                        Text(
                          "Resend OTP 57",
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54),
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
    );
  }
}
