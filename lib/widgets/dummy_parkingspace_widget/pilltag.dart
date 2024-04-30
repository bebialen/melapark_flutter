import 'package:flutter/material.dart';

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
        height: 20, // Adjust height as needed
        width: 40, // Adjust width as needed
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: Colors.green),
        ),
        child: Center(
          child: Text(text),
        ),
      ),
    );
  }
}
