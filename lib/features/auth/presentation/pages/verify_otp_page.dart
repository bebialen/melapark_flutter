import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/widgets/custom_button.dart';

import '../../../../core/constants/text_constants.dart';

class VerifyOtpPage extends StatefulWidget {
  final Map<String, dynamic>? extraData;

  VerifyOtpPage({Key? key, this.extraData}) : super(key: key);

  @override
  _VerifyOtpPageState createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String otp = '';

  @override
  Widget build(BuildContext context) {
    final String? fromRoute = widget.extraData?['from'];
    final String? phoneNumber = widget.extraData?['phone'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: booking_white,
        surfaceTintColor: booking_white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: booking_green),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: BlocListener<AuthenticationBloc, AuthenticationState>(
        listener: (_context, state) {
          print(state);
          if (state is AuthStateInit) {
            const CircularProgressIndicator();
          } else if (state is AuthOtpVerified) {
            context.go(RouterPath.home);
          } else if (state is AuthOtpVerificationFailed) {
            print('show snack');
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Incorrect otp!'),
                duration: Duration(seconds: 1),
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
                  const Text(
                    verificationCode,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: dimblack),
                  ),
                  const SizedBox(height: 0),
                  Text(
                    "$verificationCodeSent ${widget.extraData?['phone']}",
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: dimblack),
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
                          LengthLimitingTextInputFormatter(4),
                        ],
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.length != 4) {
                            return 'Please enter OTP correctly';
                          }
                          return null;
                        },
                        controller: _otpController,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                          color: background_black,
                        ),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: enterOtp,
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
                  ),
                  const SizedBox(height: 20),
                  CustomButton(
                    shape: ButtonShape.semiRounded,
                    color: booking_green,
                    text: verify,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<AuthenticationBloc>().add(
                              OtpVerifyEvent(widget.extraData?['phone']!, otp),
                            );
                      }
                    },
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: 50,
                    textColor: booking_white,
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          noOtp,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: dimblack),
                        ),
                        Text(
                          resend, //change if functionality changes
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: dimblack),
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
