import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RoundedDropdownField extends StatefulWidget {
  final List<String> items;
  final String? value;
  final String? labelText;
  final String? hintText;
  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;

  const RoundedDropdownField(
      {Key? key,
      required this.items,
      this.hintText,
      this.value,
      this.labelText,
      this.onChanged,
      this.validator})
      : super(key: key);

  @override
  _RoundedDropdownFieldState createState() => _RoundedDropdownFieldState();
}

class _RoundedDropdownFieldState extends State<RoundedDropdownField> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 50, 15, 0),
        child: DropdownButtonFormField<String>(
          value: widget.value,
          items: widget.items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: (newValue) {
            widget.onChanged?.call(newValue);
          },
          validator: widget.validator,
          decoration: InputDecoration(
            hintText: widget.hintText ??AppLocalizations.of(context)!.
            select,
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
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: background_black),
            ),
          ),
        ),
      ),
    );
  }
}
