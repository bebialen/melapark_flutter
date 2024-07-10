import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CircularTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final bool obscureText;
  final String? errorText;
  final TextEditingController? controller;
  final TextInputType keyboardType;


  const CircularTextField(
      {Key? key, this.hintText, this.labelText, this.obscureText = false,this.controller, this.errorText, this.keyboardType = TextInputType.text,})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      inputFormatters: [
        LengthLimitingTextInputFormatter(45),
        if (keyboardType == TextInputType.text)  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')), // Apply custom formatter

      ],
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        errorText: errorText,
        labelStyle: TextStyle(
            color: Theme.of(context).hintColor

        ),
        filled: true,

        fillColor: Theme.of(context).scaffoldBackgroundColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:  BorderSide(
              color: Theme.of(context).primaryColorDark, width: 1), // Set the outline border color
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
        ),


        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: Theme.of(context).primaryColorDark, width: 2), // Set the outline border color
        ),
      ),
    );
  }
}


// class NoNumbersTextInputFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(
//       TextEditingValue oldValue, TextEditingValue newValue) {
//     // Use a regular expression to remove numbers
//     String filteredText = newValue.text.replaceAll(RegExp(r'[0-9]'), '');
//     return TextEditingValue(
//       text: filteredText,
//       selection: newValue.selection,
//     );
//   }
// }