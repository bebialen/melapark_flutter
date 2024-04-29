import 'package:flutter/material.dart';

class RoundedDropdownField extends StatelessWidget {
  final List<String> items;
  final String? value;
  final void Function(String?)? onChanged;

  const RoundedDropdownField({
    Key? key,
    required this.items,
    this.value,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent, // Transparent background to show the outline
        borderRadius: BorderRadius.circular(10), // Adjust the radius for rounded corners
        border: Border.all(color: Colors.grey), // Outline color
      ),
      // padding: EdgeInsets.fromLTRB(10,0,225,0),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          
          padding: EdgeInsets.fromLTRB(10,0,225,0),

          value: value,
          onChanged: onChanged,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                textAlign: TextAlign.start, // Align text to the start position
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
