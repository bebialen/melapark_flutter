import 'package:flutter/material.dart';

import '../../core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PillTag extends StatelessWidget {
  final String text;
  final bool isSelected;
  // final VoidCallback? onTap; // <-- Add this

  PillTag({
    Key? key,
    required this.text,
    this.isSelected = false,
    // this.onTap, // <-- Accept it here
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: text.isNotEmpty,
      child: Container(
        decoration: BoxDecoration(
          color: green,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: green),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Center(
            child: Text(
              text,
              style: TextStyle(color: booking_white),
            ),
          ),
        ),
      ),
    );
  }
}
