import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';



class VehicleNumberTextField extends StatefulWidget {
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
  _VehicleNumberTextFieldState createState() => _VehicleNumberTextFieldState();
}

class _VehicleNumberTextFieldState extends State<VehicleNumberTextField> {
  String _validation = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(0, 0, 150, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  AppLocalizations.of(context)!.vehNum,
                  style: TextStyle(fontFamily: 'Montserrat'),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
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
                      setState(() {
                        _validation =AppLocalizations.of(context)!.valNum;
                      });
                      return '';
                      // return AppLocalizations.of(context)!.valNum;
                    }
                    if (!_validateStateCode(value)) {
                      setState(() {
                        _validation = "Enter correct state code";
                      });
                      return '';
                    }
                    setState(() {
                      _validation = ''; // Clear error message when valid
                    });
                    return null;
                  },
                  controller: widget.controller1,
                  maxLength: 4,
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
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
                      setState(() {
                        _validation=AppLocalizations.of(context)!.valNum;
                      });
                      return '';
                      // return AppLocalizations.of(context)!.valNum;
                    }
                    if (!_validateAlpha(value)) {
                      setState(() {
                        _validation="Invalid alpha character";
                      });
                      return '';
                      // return 'Invalid alpha character';
                    }
                    return null;
                  },
                  onChanged: (val) {
                    if (val.length == 2 || val.length == 1) {
                      if (_validateAlpha(val)) {
                        FocusScope.of(context).nextFocus();
                      }
                    }
                    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo2(val));
                  },
                  controller: widget.controller2,
                  maxLength: 2,
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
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
                      setState(() {
                        _validation=AppLocalizations.of(context)!.valNum;
                      });
                      return '';
                      // return AppLocalizations.of(context)!.valNum;
                    }
                    if (!_validateNumber(value)) {
                      setState(() {
                        _validation= 'Invalid Number';
                      });
                      return '';
                    }
                    return null;
                  },
                  onChanged: (val) {
                    if (val.length == 4) {
                      if (_validateNumber(val)) {
                        FocusScope.of(context).unfocus();
                      }
                    }
                    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo3(val));
                  },
                  controller: widget.controller3,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: InputDecoration(
                    filled: true,
                    counterText: '',
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Theme.of(context).primaryColorDark),
                    ),
                  ),
                ),
              ),

            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_validation, style: TextStyle(color: Colors.red, fontSize: 10),),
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
    // Allow either 1 or 2 alphabet characters
    return RegExp(r'^[a-zA-Z]{1,2}$').hasMatch(value);
  }

  bool _validateNumber(String value) {
    // Example: "1000" - must be 1 to 4 digits
    return RegExp(r'^\d{1,4}$').hasMatch(value);
  }

}
