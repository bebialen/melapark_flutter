

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/text_constants.dart';

class VerifiedPillButton extends StatelessWidget {
  const VerifiedPillButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.lightGreen, // Assuming green color
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green), // Assuming light green color
      ),
      child: Text(
        verified,
        style: TextStyle(color: Colors.white),
      ),
    );
    onTap: () {
    // Implement onTap functionality if needed
    };
  }
}
