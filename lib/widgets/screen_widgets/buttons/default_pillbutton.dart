

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/text_constants.dart';

class DefaultPillButton extends StatelessWidget {
  DefaultPillButton({super.key});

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
        defaultpill,
        style: TextStyle(color: Colors.white),
      ),
    );
    onTap: () {
      // Implement onTap functionality if needed
    };
  }
}
