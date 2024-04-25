import 'package:flutter/material.dart';
import '../../colours.dart';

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
    return Center(
      child: GestureDetector(
        onTap: () {
          setState(() {
            isSelected = !isSelected;
          });
        },
        child: Container(
          height: 20, // Adjust height as needed
          child: Center(
            child: Text(widget.text ?? ''), // Use widget.text with null check
          ),
          decoration: BoxDecoration(
            color: isSelected ? Colors.green : Colors.white, // Change color based on isSelected
            borderRadius: BorderRadius.circular(20), // Adjust the radius for pill shape
            border: Border.all(color: Colors.green), // Add border color
          ),
          width: 50, // Adjust width as needed
        ),
      ),
    );
  }
}
