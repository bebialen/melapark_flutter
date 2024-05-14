import 'package:flutter/material.dart';

import '../../core/constants/Ui_Colors.dart';

class PillTag extends StatelessWidget {
  final String text;
  final bool isSelected;

  PillTag({Key? key, required this.text, this.isSelected = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Add onTap functionality if needed
      },
      child: Container(
        height: 30, // Adjust height as needed
        width: 70, // Adjust width as needed
        decoration: BoxDecoration(
          color:  Colors.green,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: green),
        ),
        child: Center(
          child: Text(text, style: TextStyle(color:booking_white),),
        ),
      ),
    );
  }
}
