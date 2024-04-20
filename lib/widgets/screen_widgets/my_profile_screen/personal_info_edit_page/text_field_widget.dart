import 'package:flutter/material.dart';

class CircularTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final bool obscureText;

  const CircularTextField(
      {Key? key, this.hintText, this.labelText, this.obscureText = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        filled: true,
        fillColor: Colors.grey[200],
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
              color: Colors.black), // Set the outline border color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
              color: Colors.black), // Set the outline border color
        ),
      ),
    );
  }
}
