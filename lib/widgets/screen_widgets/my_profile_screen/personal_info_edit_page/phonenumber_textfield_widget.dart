import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PhoneNumberTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final String? prefixText; // New parameter for the phone number code
  final bool obscureText;
  final TextEditingController? controller;
  final errorText;

  const PhoneNumberTextField({
    Key? key,
    this.hintText,
    this.labelText,
    this.prefixText, // Initialize the prefixText parameter
    this.obscureText = false,
    this.controller,
    this.errorText
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: (){
        print('hello');
        // context.go('/non-auth/verify-otp');
      },
      readOnly: true,
      controller: controller,
      obscureText: obscureText,
      maxLength: 10,

      keyboardType: TextInputType.numberWithOptions(),
      decoration: InputDecoration(
        errorText: errorText,
        hintText: hintText,

        labelText: labelText,


          prefixText: prefixText,
          prefixStyle: TextStyle(color: background_black),// Set the prefixText value
          filled: true,
          fillColor: booking_grey200,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
                color: background_black), // Set the outline border color
          ),

          focusedBorder: OutlineInputBorder(

            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
                color: background_black), // Set the outline border color
          ),
        ),

    );
  }
}
