import 'package:flutter/material.dart';

class SwitchExample extends StatefulWidget {
  final bool defaultValue ;

  const SwitchExample({Key? key, required this.defaultValue}) : super(key: key);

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
      activeColor: Colors.red,
      onChanged: (bool value) {
        setState(() {
          // Update the switch value when it's toggled
          _switchValue = value;
        });
      },
    );
  }
}

