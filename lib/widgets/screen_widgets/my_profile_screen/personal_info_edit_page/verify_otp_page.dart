import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/widgets/custom_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../blocks/verify_otp/verify_otp_block.dart';
import '../../../../blocks/verify_otp/verify_otp_event.dart';
import '../../../../core/constants/text_constants.dart';

class VerifyPhoneOtpPage extends StatefulWidget {
  final Map<String, dynamic>? extraData;

  VerifyPhoneOtpPage({Key? key, this.extraData}) : super(key: key);

  @override
  _VerifyOtpPageState createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyPhoneOtpPage> {
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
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
                   Text(
                    AppLocalizations.of(context)!.verificationCode,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54),
                  ),
                  const SizedBox(height: 0),
                  Text(
                    "${AppLocalizations.of(context)!.verificationCodeSent}$phoneNumber",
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
                            return AppLocalizations.of(context)!.
                            entOtp;
                          }
                          return null;
                        },
                        controller: _otpController,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.enterOtp,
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
                    color: const Color(0xff3E7C0F),
                    text: AppLocalizations.of(context)!.verify,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<VerifyOtpBloc>().add(
                              OtpVerifyEvent(widget.extraData?['phone']!, otp) ,
                            );
                      }
                    },
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: 50,
                    textColor: Colors.white,
                  ),
                  const SizedBox(height: 20),
                   Padding(
                    padding: EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.noOtp,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54),
                        ),
                        Text(
                          AppLocalizations.of(context)!.resend, //change if functionality changes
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
