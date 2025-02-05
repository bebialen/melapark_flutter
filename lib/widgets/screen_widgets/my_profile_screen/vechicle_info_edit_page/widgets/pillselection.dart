import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PillSelector extends StatefulWidget {
  final String? text; // Declare text as final
  PillSelector({Key? key, required this.text}) : super(key: key); // Make text required in the constructor

  @override
  _PillSelectorState createState() => _PillSelectorState();
}

class _PillSelectorState extends State<PillSelector> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected = !isSelected;
        });
      },
      child: Container(
        child: Center(

          child: Text(widget.text ?? ''), // Use widget.text with null check
        ),
        decoration: BoxDecoration(

          color: isSelected ? green : booking_white, // Change color based on isSelected
          borderRadius: BorderRadius.circular(20), // Adjust the radius for pill shape
          border: Border.all(color: green), // Add border color
        ),
        width: 100,
        height: 45,// Adjust width as needed


      ),
    );
  }
}
