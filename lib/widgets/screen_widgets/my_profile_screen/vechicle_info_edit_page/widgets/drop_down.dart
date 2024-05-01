import 'package:flutter/material.dart';



class RoundedDropdownField extends StatelessWidget {
  final List<String> items;
  final String? value;
  final String? labelText;
  final String? hintText;
  final void Function(String?)? onChanged;

  const RoundedDropdownField({
    Key? key,
    required this.items,
    this.hintText,
    this.value,
    this.labelText,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 50, 15, 0),
        child: DropdownButtonFormField<String>(
          value: value,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText ?? 'Select',
            labelText: labelText,
            hintStyle: TextStyle(fontSize: 14),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.black),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}
