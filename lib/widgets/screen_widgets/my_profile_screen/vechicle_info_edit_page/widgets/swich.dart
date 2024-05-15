import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';

import '../../../../../core/constants/Ui_Colors.dart';

class SwitchExample extends StatefulWidget {
  final bool defaultValue;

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
      activeColor: red,
      onChanged: (bool value) {
        context
            .read<RemoteSaveVehicleDetailsBloc>()
            .add(OnChangeIsPrimary(value ? 1 : 0));
        setState(() {
          // Update the switch value when it's toggled
          _switchValue = value;
        });
      },
    );
  }
}
