import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PillSelectorSquareButton extends StatefulWidget {
  final String? text; // Declare text as final
  PillSelectorSquareButton({Key? key, required this.text}) : super(key: key); // Make text required in the constructor

  @override
  _PillSelectorSquareButtonState createState() => _PillSelectorSquareButtonState();
}

class _PillSelectorSquareButtonState extends State<PillSelectorSquareButton> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: GestureDetector(
        onTap: () {
          setState(() {
            isSelected = !isSelected;
          });
        },
        child: Container(
          height: 40, // Adjust height as needed
          child: Center(
            child: Text(
              widget.text ?? '',
              overflow: TextOverflow.ellipsis, // Handle overflow
            ),
          ),
          decoration: BoxDecoration(
            color: isSelected ? green : booking_white, // Change color based on isSelected
            borderRadius: BorderRadius.circular(10), // Adjust the radius for pill shape
            border: Border.all(color: green), // Add border color
          ),
          width: 100, // Adjust width as needed
        ),
      ),
    );
  }
}
