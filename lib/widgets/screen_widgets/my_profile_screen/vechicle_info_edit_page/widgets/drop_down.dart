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
    return Theme(
      data: Theme.of(context).copyWith(
        canvasColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      child: DropdownButtonFormField<String>(
        value: widget.value,
        items: widget.items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: TextStyle(fontSize: 14),
            ),
          );
        }).toList(),
        onChanged: (newValue) {
          widget.onChanged?.call(newValue);
        },
        validator: widget.validator,
        decoration: InputDecoration(
          hintText: widget.hintText ?? AppLocalizations.of(context)!.select,
          labelText: widget.labelText,
          labelStyle: TextStyle(
              color: Theme.of(context).primaryColorDark,
              fontFamily: 'Montserrat'),
          hintStyle: TextStyle(
              fontSize: 14,
              color: Theme.of(context).hintColor,
              fontFamily: 'Montserrat'),
          filled: true,
          fillColor: Theme.of(context).scaffoldBackgroundColor,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: Colors.grey, width: 1.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                BorderSide(color: Theme.of(context).indicatorColor, width: 1.0),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            // gapPadding: 10,

            borderSide: BorderSide(color: Colors.grey, width: 1.0),
          ),
        ),
      ),
    );
  }
}
