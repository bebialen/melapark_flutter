import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/sendOtp_bloc/sendOtp_bloc.dart';
import 'package:winpark/blocks/sendOtp_bloc/sendOtp_event.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_bloc.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_event.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_state.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import '../../../../../core/constants/Ui_Colors.dart';
import '../../../../../core/constants/asset_constants.dart';
import '../../../../../core/constants/text_constants.dart';
import '../../../../custom_button.dart';



class UpdatePhoneNumberScreen extends StatefulWidget {
  final UserProfile? userProfile;
  const UpdatePhoneNumberScreen({Key? key, required this.userProfile}) :super(key: key);

  @override
  State<UpdatePhoneNumberScreen> createState() => _UpdatePhoneNumberScreenState();
}

class _UpdatePhoneNumberScreenState extends State<UpdatePhoneNumberScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _otpFormKey = GlobalKey<FormState>();

  bool _isOtpVisible = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Theme.of(context).appBarTheme.backgroundColor,
        title: Text(phoneHeading, style: TextStyle(color: Theme.of(context).primaryColor),),
        centerTitle: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            GoRouter.of(context).go('/editprofile');
          },

          // Navigate back when the back button is pressed
          // Navigator.pop(context);
        ),
        actions: [
          TextButton(
            onPressed: (){
              // validateAndSave();

              if (_otpFormKey.currentState!.validate()) {
                String otp = _otpController.text;
                String phoneNumber = _phoneController.text;
                context.read<RemoteUpdatePhoneNumberBloc>().add(OnChangePhoneNumber(phoneNumber));
                context.read<RemoteUpdatePhoneNumberBloc>().add(OnChangeOtp(otp));
                context.read<RemoteUpdatePhoneNumberBloc>().add(UpdatePhoneNumberEvent());
                // Handle OTP verification
              }

            },
            child: Text(
              save,
              style: TextStyle(color:  Theme.of(context).shadowColor,),
            ),
          ),
        ],
      ),
      body: Center(
        child: BlocListener<RemoteUpdatePhoneNumberBloc, RemoteUpdatePhoneNumberState>(
          listener: (context, state) {
            if (state is RemoteUpdatePhoneNumberDone) {
              context.read<RemoteGetProfileDetailsBloc>().add(getProfileDetails());
              // context.read<RemoteGetProfileDetailsBloc>().add(getProfileDetails());
              GoRouter.of(context).go('/profileScreen');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Phone number updated successfully')),
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: _phoneController,
                    style:  TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Theme.of(context).primaryColor,
                    ),
                    keyboardType: TextInputType.phone,
                    textAlign: TextAlign.start,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: const Text(phonenumber),
                      labelStyle: TextStyle(color: Theme.of(context).hintColor),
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
                            Text(
                              "+91",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color:Theme.of(context).primaryColor,
                              ),
                            )
                          ],
                        ),
                      ),
                      prefixStyle:  TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).primaryColor,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(color: booking_grey, width: 2.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(color: booking_green, width: 2.0),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(color: booking_grey, width: 2.0),
                      ),
                    ),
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
                  shape: ButtonShape.semiRounded,
                  color: Theme.of(context).shadowColor,
                  text: send_otp,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      String phoneNumber = _phoneController.text;
                      context.read<RemoteSendOtpBloc>().add(OnChangePhone(phoneNumber));
                      context.read<RemoteSendOtpBloc>().add(SendOtpEvent());
                      setState(() {
                        _isOtpVisible = true;
                      });
                      print('PhoneNumber sent: $phoneNumber');
                    }
                  },
                  height: 44,
                  textColor: booking_white,
                ),
                const SizedBox(height: 16.0),
                if (_isOtpVisible) buildContent(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildContent() {
    return Padding(
      padding: const EdgeInsets.only(top: 0, bottom: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                Enter_otp,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).hintColor,
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _otpFormKey,
                  child: TextFormField(
                    controller: _otpController,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty || value.length != 4) {
                        return 'Please enter OTP correctly';
                      }
                      return null;
                    },
                    style:  TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Theme.of(context).shadowColor,
                    ),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: enterOtp,


                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        // Handle OTP value change if necessary
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // CustomButton(
              //   shape: ButtonShape.semiRounded,
              //   color: booking_green,
              //   text: verify,
              //   onPressed: () {
              //     // if (_otpFormKey.currentState!.validate()) {
              //     //   String otp = _otpController.text;
              //     //   String phoneNumber = _phoneController.text;
              //     //   context.read<RemoteUpdatePhoneNumberBloc>().add(OnChangePhoneNumber(phoneNumber));
              //     //   context.read<RemoteUpdatePhoneNumberBloc>().add(OnChangeOtp(otp));
              //     //   context.read<RemoteUpdatePhoneNumberBloc>().add(UpdatePhoneNumberEvent());
              //     //   // Handle OTP verification
              //     // }
              //   },
              //   width: MediaQuery.of(context).size.width * 0.9,
              //   height: 50,
              //   textColor: booking_white,
              // ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.only(left: 15, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Text(
                    //   noOtp,
                    //   style: TextStyle(
                    //     fontSize: 12,
                    //     fontWeight: FontWeight.w500,
                    //     color: dimblack,
                    //   ),
                    // ),
                    // Text(
                    //   resend,
                    //   style: TextStyle(
                    //     fontSize: 12,
                    //     fontWeight: FontWeight.w500,
                    //     color: dimblack,
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
