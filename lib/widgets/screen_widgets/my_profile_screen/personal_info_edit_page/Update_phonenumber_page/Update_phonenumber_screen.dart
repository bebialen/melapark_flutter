import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/blocks/sendOtp_bloc/sendOtp_bloc.dart';
import 'package:parkochi/blocks/sendOtp_bloc/sendOtp_event.dart';
import 'package:parkochi/blocks/sendOtp_bloc/sendOtp_state.dart';
import 'package:parkochi/blocks/updatePhoneNumber_bloc/updatePhoneNumber_bloc.dart';
import 'package:parkochi/blocks/updatePhoneNumber_bloc/updatePhoneNumber_event.dart';
import 'package:parkochi/blocks/updatePhoneNumber_bloc/updatePhoneNumber_state.dart';
import 'package:parkochi/models/GetProfileDetails.dart';
import '../../../../../core/constants/Ui_Colors.dart';
import '../../../../../core/constants/asset_constants.dart';
import '../../../../../core/constants/router_constants.dart';
import '../../../../custom_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class UpdatePhoneNumberScreen extends StatefulWidget {
  final UserProfile? userProfile;
  final String phone;

  const UpdatePhoneNumberScreen({Key? key, this.userProfile, required this.phone}) : super(key: key);

  @override
  State<UpdatePhoneNumberScreen> createState() => _UpdatePhoneNumberScreenState();
}

class _UpdatePhoneNumberScreenState extends State<UpdatePhoneNumberScreen> {
  late TextEditingController _phoneController;
  late TextEditingController _otpController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _otpFormKey = GlobalKey<FormState>();
  bool _isSaveButtonVisible = false;
  bool _isOtpVisible = false;
  bool _isInvalidOtp = false;
  bool _isLoading = false;
  bool _isOtpLoading = false;
  Color _buttonColor = Colors.grey; // Default to grey


  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _otpController = TextEditingController();
    _phoneController.text = widget.phone;
    _phoneController.addListener(_checkIfPhoneChanged);
    _otpController.addListener(_checkIfOtpChanged);
  }

  void _checkIfPhoneChanged() {
    setState(() {

      _buttonColor = (_phoneController.text == widget.phone) ? Colors.grey : Theme.of(context).shadowColor;
      _isOtpVisible = false;
      _isLoading = false; // Reset loading state
      _otpController.clear();
      _isSaveButtonVisible = false;

    });
  }

  void _checkIfOtpChanged() {
    if(_isInvalidOtp == true){
      setState(() {
        setState(() {
          _isInvalidOtp = false;
          _isOtpLoading = false;
        });
      });
    }
  }




  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }





  void _showDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Text(AppLocalizations.of(context)!.accountExists),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _phoneController.clear();
                // context.read<RemoteGetProfileDetailsBloc>().add(getProfileDetails());
              },
              child: Text(AppLocalizations.of(context)!.ok),
            ),
          ],
        );
      },
    );
  }

  void _startDelay() async {

    setState(() {
      _isLoading = true;
    });
    await Future.delayed(Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }



  @override
  Widget build(BuildContext context) {
    if (_formKey.currentState != null && !_formKey.currentState!.validate()) {
      setState(() {
      });
    }
    return Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Theme.of(context).indicatorColor,
            selectionColor: Theme.of(context).indicatorColor.withOpacity(0.5), // Color of the selected text background
            selectionHandleColor: Theme.of(context).indicatorColor, // Color of the text selection handles
          ),
        ),
    child: Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        surfaceTintColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text(
          AppLocalizations.of(context)!.phone,
          style: TextStyle(
            color: Theme.of(context).appBarTheme.titleTextStyle?.color,
            fontSize: 20,
            fontFamily: 'Montserrat',
          ),
        ),
        centerTitle: false,
        leading: Platform.isIOS
            ? CupertinoNavigationBarBackButton(  // iOS-specific back button
          onPressed: () {
            context.pop(); // iOS navigation back action
          },
          color: Theme.of(context).splashColor,
        )
            : IconButton(  // Android or other platforms
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop(); // Android navigation back action
          },
          color: Theme.of(context).splashColor,  // Color remains the same for both
        ),

        actions: [
          Visibility(
            visible: _isSaveButtonVisible,
            child: TextButton(
              onPressed: ()async{
                if (_otpFormKey.currentState!.validate()) {

                  TextInput.finishAutofillContext();
                  String otp = _otpController.text;
                  String phoneNumber = _phoneController.text;
                  context.read<RemoteUpdatePhoneNumberBloc>().add(OnChangePhoneNumber(phoneNumber));
                  context.read<RemoteUpdatePhoneNumberBloc>().add(OnChangeOtp(otp));
                  context.read<RemoteUpdatePhoneNumberBloc>().add(UpdatePhoneNumberEvent());
                }
              },
              child: Text(
                AppLocalizations.of(context)!.
                save,
                style: TextStyle(color: Theme.of(context).shadowColor),
              ),
            ),
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [


          BlocListener<RemoteUpdatePhoneNumberBloc, RemoteUpdatePhoneNumberState>(listener: (context, state) {
            if (state is RemoteUpdatePhoneNumberDone) {
              context.pushReplacementNamed(RouterPath.home, extra: {"initialScreenIndex": 3});
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(
                    AppLocalizations.of(context)!.
                    phoneUpdate)),
              );
            }
            if(state is RemoteUpdatePhoneNumberLoading){
              _isOtpLoading = true;

            }
            if (state is RemoteUpdatePhoneNumberValidation) {
              setState(() {
                _isOtpLoading = true;
                _isInvalidOtp = true;
                // _isLoading = true;
              });
              _otpFormKey.currentState?.validate();
            }

          }),


          BlocListener<RemoteSendOtpBloc, RemoteSendOtpState>(
            listener: (context, state) {
              if (state is RemoteSendOtpDone) {
                if (state.sendOtpResponse?.logCodes[0].logCode==2092) {
                  _showDialog();

                  setState(() {
                    _isOtpVisible = false;
                    _isSaveButtonVisible = false;
                  });
                }else{
                  setState(() {
                    _isOtpVisible = true;
                    _isSaveButtonVisible = true;
                  });
                }
              }
              if(state is RemoteSendOtpLoading){
                setState(() {
                  _isOtpVisible = false;
                  _isSaveButtonVisible = false;
                });
              }

            },
          )



        ],
        child: Center(
          child: Container(
            padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: _phoneController,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Theme.of(context).primaryColor,
                    ),
                    keyboardType: TextInputType.phone,
                    textAlign: TextAlign.start,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: AppLocalizations.of(context)!.phonenumber,
                      labelStyle: TextStyle(color: Theme.of(context).primaryColorDark),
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
                              style: TextStyle(fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).primaryColor,
                              ),
                            )
                          ],
                        ),
                      ),
                      prefixStyle: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).primaryColor,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: booking_grey, width: 1.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: booking_green, width: 1.0),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: booking_grey, width: 1.0),
                      ),

                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    validator: (value) {
                      // print('_____the controller value is $value');
                      if (value == null || value.isEmpty) {
                        return AppLocalizations.of(context)!.entPn;
                      } else if (value.length != 10) {
                        return AppLocalizations.of(context)!.pnCheck;
                      } else if (value == widget.phone) {
                        return AppLocalizations.of(context)!.pnDiff;
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 16.0),
                CustomButton(
                  shape: ButtonShape.semiRounded,
                  color: _buttonColor,
                  text: AppLocalizations.of(context)!.send_Otp,
                  onPressed: _buttonColor == Colors.grey?null : () {
                    if (_formKey.currentState!.validate()) {

                      _startDelay();
                      _otpController.clear();
                      String phoneNumber = _phoneController.text;
                      context.read<RemoteSendOtpBloc>().add(OnChangePhone(phoneNumber));
                      context.read<RemoteSendOtpBloc>().add(SendOtpEvent());
                      setState(() {
                        _isSaveButtonVisible = true;
                        _isOtpVisible = true;
                      });
                    }
                  },
                  height: 44,
                  textColor: booking_white,
                ),
                SizedBox(height: 16.0),
                // if (_isOtpVisible) buildContent(),
                if (_isOtpVisible)
                  _isLoading ? CircularProgressIndicator() : buildContent(),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }

  Widget buildContent() {
    if (_otpFormKey.currentState != null && !_otpFormKey.currentState!.validate()) {
      setState(() {});
    }
    return Padding(
      padding: const EdgeInsets.only(top: 0, bottom: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                  AppLocalizations.of(context)!.verificationCodeSent,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.04, // 4% of screen width
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).hintColor,
                  ),
                  overflow: TextOverflow.ellipsis, // Ensures text doesn't overflow
                ),


              // Second Text widget - Font size is also responsive
              Text(
                _phoneController.text,
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.04, // 4% of screen width
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).hintColor,
                ),
                overflow: TextOverflow.ellipsis, // Avoid overflow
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
                      LengthLimitingTextInputFormatter(6),
                    ],
                    validator: (value) {if(_isInvalidOtp) {
                      return   AppLocalizations.of(context)!.
                      inOtp;
                    }
                    if (value == null || value.isEmpty || value.length != 6) {
                      return AppLocalizations.of(context)!.
                      entOtp;
                    }
                    return null;
                    },
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Theme.of(context).shadowColor,
                    ),

                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.enterOtp,
                      suffix: _isOtpLoading?Icon(Icons.error_rounded, color: Colors.red.shade900,):null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),

                      ),

                    ),
                    onChanged: (value) {
                      // Handle OTP value change if necessary
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Add any text widgets here if needed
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





