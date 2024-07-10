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
      {Key? key,
      this.hintText,
      this.labelText,
      this.obscureText = false,
      this.controller,
      this.errorText})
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
        labelStyle: TextStyle(color: Theme.of(context).primaryColorDark),
        filled: true,
        fillColor: Theme.of(context).scaffoldBackgroundColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: booking_grey, width: 1), // Set the outline border color
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: Theme.of(context).primaryColorDark,
              width: 1), // Set the outline border color
        ),
      ),
    );
  }
}
