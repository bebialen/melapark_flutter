

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

import '../../../core/constants/text_constants.dart';

class VerifiedPillButton extends StatelessWidget {
  const VerifiedPillButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: green_light, // Assuming green color
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: booking_green), // Assuming light green color
      ),
      child: Text(
        verified,
        style: TextStyle(color: booking_white),
      ),
    );
    onTap: () {
    // Implement onTap functionality if needed
    };
  }
}
