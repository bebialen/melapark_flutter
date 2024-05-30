import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:winpark/core/constants/text_constants.dart';

import '../../../../../blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';

class VehicleNumberTextField extends StatelessWidget {
  final TextEditingController controller1;
  final TextEditingController controller2;
  final TextEditingController controller3;

  VehicleNumberTextField({
    Key? key,
    required this.controller1,
    required this.controller2,
    required this.controller3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RemoteSaveVehicleDetailsBloc _saveVehicleDetailsBloc =
    BlocProvider.of<RemoteSaveVehicleDetailsBloc>(context);
    final _formKey = GlobalKey<FormState>();

    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(0, 0, 165, 10),
            child: Text(AppLocalizations.of(context)!.vehNum),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  onChanged: (val) {
                    if (val.length == 4) {
                      if (_validateStateCode(val)) {
                        FocusScope.of(context).nextFocus();
                      }
                    }
                    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo(val));
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.valNum;
                    }
                    if (!_validateStateCode(value)) {
                      return 'Invalid state code';
                    }
                    return null;
                  },
                  controller: controller1,
                  maxLength: 4,
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.valNum;
                    }
                    if (!_validateAlpha(value)) {
                      return 'Invalid alpha character';
                    }
                    return null;
                  },
                  onChanged: (val) {
                    if (val.length == 1) {
                      if (_validateAlpha(val)) {
                        FocusScope.of(context).nextFocus();
                      }
                    }
                    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo2(val));
                  },
                  controller: controller2,
                  maxLength: 1,
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.valNum;
                    }
                    if (!_validateNumber(value)) {
                      return 'Invalid number';
                    }
                    return null;
                  },
                  onChanged: (val) {
                    if (val.length == 4) {
                      if (_validateNumber(val)) {
                        FocusScope.of(context).unfocus(); // Remove focus after completing entry
                      }
                    }
                    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo3(val));
                  },
                  controller: controller3,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: InputDecoration(
                    filled: true,
                    counterText: '',
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // Adjusted radius
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  bool _validateStateCode(String value) {
    // Example: "tn75" - must start with two characters and be followed by 2-4 characters
    return RegExp(r'^[a-zA-Z]{2}[a-zA-Z0-9]{2,4}$').hasMatch(value);
  }

  bool _validateAlpha(String value) {
    // Example: "X" - must be a single alphabet character
    return RegExp(r'^[a-zA-Z]$').hasMatch(value);
  }

  bool _validateNumber(String value) {
    // Example: "1000" - must be 4 digits
    return RegExp(r'^\d{4}$').hasMatch(value);
  }
}
