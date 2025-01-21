import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SwitchExample extends StatefulWidget {
  final bool defaultValue;
  final Function(bool) onChanged;

  const SwitchExample({Key? key, required this.defaultValue, required this.onChanged}) : super(key: key);

  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  late bool switchValue;

  @override
  void initState() {
    super.initState();
    switchValue = widget.defaultValue; // Initialize the switch value with the default value
  }

  @override
  void didUpdateWidget(covariant SwitchExample oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.defaultValue != oldWidget.defaultValue) {
      switchValue = widget.defaultValue; // Update switchValue if defaultValue has changed
    }
  }

  @override
  Widget build(BuildContext context) {
    // Check the platform to determine which switch to show
    if (Theme.of(context).platform == TargetPlatform.iOS) {
      return CupertinoSwitch(
        value: switchValue,
        inactiveThumbColor: Colors.white,
        activeTrackColor: booking_greenlight, // Retained from original code
        inactiveTrackColor: booking_offgrey,  // Retained from original code
        onChanged: (bool value) {
          setState(() {
            switchValue = value;
          });
          widget.onChanged(value); // Pass the new value to the callback
        },
      );
    } else {
      return Switch(
        value: switchValue,
        inactiveThumbColor: Colors.white,
        activeTrackColor: booking_greenlight, // Retained from original code
        inactiveTrackColor: booking_offgrey,  // Retained from original code
        activeColor: Theme.of(context).unselectedWidgetColor, // Retained from original code
        onChanged: (bool value) {
          setState(() {
            switchValue = value; // Update the switch value when it's toggled
          });
          widget.onChanged(value); // Pass the new value to the callback
        },
      );
    }
  }
}
