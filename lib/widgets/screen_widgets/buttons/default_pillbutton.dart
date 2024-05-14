

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

import '../../../core/constants/text_constants.dart';

class DefaultPillButton extends StatelessWidget {
  DefaultPillButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: green_light, // Assuming green color
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: green), // Assuming light green color
      ),
      child: Text(
        defaultpill,
        style: TextStyle(color: booking_white),
      ),
    );
    onTap: () {
      // Implement onTap functionality if needed
    };
  }
}
