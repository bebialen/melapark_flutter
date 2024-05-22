import 'package:flutter/material.dart';

import '../../../../../core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SwitchExample extends StatefulWidget {
  final bool defaultValue;
  final Function(bool) onChanged;

  const SwitchExample(
      {Key? key, required this.defaultValue, required this.onChanged})
      : super(key: key);
  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  late bool _switchValue;

  @override
  void initState() {
    super.initState();
    // Initialize the switch value with the default value
    _switchValue = widget.defaultValue;
  }

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: _switchValue,
      activeColor: green,
      onChanged: (bool value) {
        widget.onChanged(value); // Pass the new value to the callback
        setState(() {
          // Update the switch value when it's toggled
          _switchValue = value;
        });
      },
    );
  }
}
