import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

class RoundedDropdownField extends StatefulWidget {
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
  _RoundedDropdownFieldState createState() => _RoundedDropdownFieldState();
}

class _RoundedDropdownFieldState extends State<RoundedDropdownField> {
  late String? _selectedValue;


  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 50, 15, 0),
        child: DropdownButtonFormField<String>(
          value: _selectedValue,
          items: widget.items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );

          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedValue = newValue;
            });
            widget.onChanged?.call(newValue);
          },
          decoration: InputDecoration(
            hintText: widget.hintText ?? 'Select',
            labelText: widget.labelText,
            hintStyle: TextStyle(fontSize: 14),
            filled: true,


            fillColor: booking_white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: background_black),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: background_black),
            ),
          ),
        ),
      ),
    );
  }
}
