import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CircularTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final bool obscureText;
  final String? errorText;
  final TextEditingController? controller;

  const CircularTextField(
      {Key? key, this.hintText, this.labelText, this.obscureText = false,this.controller, this.errorText })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        errorText: errorText,

        filled: true,
        fillColor: Colors.grey[200],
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
