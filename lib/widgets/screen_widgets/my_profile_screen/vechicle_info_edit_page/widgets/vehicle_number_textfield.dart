import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../../core/constants/text_constants.dart';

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
  @override
  Widget build(BuildContext context) {
    final vehNum = AppLocalizations.of(context)!.vehNum;
    final forExample = AppLocalizations.of(context)!.forExample;

    return Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Theme.of(context).indicatorColor,
            selectionColor: Theme.of(context).indicatorColor.withOpacity(0.5), // Color of the selected text background
            selectionHandleColor: Theme.of(context).indicatorColor, // Color of the text selection handles
          ),
        ),
    child: Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    child: Text.rich(
                      TextSpan(
                        text: '$vehNum ',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                        ), // Common style for all text
                        children: <TextSpan>[
                          TextSpan(text: '('),
                          TextSpan(
                              text: '$forExample ',
                              style: TextStyle(
                                fontStyle: FontStyle.italic,
                                fontFamily: 'Montserrat',
                              )),
                          TextSpan(
                            text: licenseNum,
                            style: TextStyle(
                              color: Colors.deepPurple,
                              fontFamily: 'Montserrat',
                            ),
                            // Style for licenseNum
                          ),
                          TextSpan(
                            text: ')', // Closing parenthesis
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    textCapitalization: TextCapitalization.characters,
                    onChanged: (val) {
                      context
                          .read<RemoteSaveVehicleDetailsBloc>()
                          .add(OnChangeVehNo(val));
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppLocalizations.of(context)!.valNum;
                      }
                      if (!_validateStateCode(value)) {
                        //
                        return 'Invalid Vehicle number format';
                      }

                      return null;
                    },
                    controller: widget.controller1,
                    maxLength: 10,
                    decoration: InputDecoration(
                      counterText: '',
                      filled: true,
                      fillColor: Theme.of(context).scaffoldBackgroundColor,
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                            color: Theme.of(context).primaryColorDark),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }

  bool _validateStateCode(String value) {
    // Example: "TN78XV9000" - must follow the pattern of 2 letters, 2 digits, 2 letters, and 4 digits
    return RegExp(r'^[a-zA-Z]{2}\d{2}[a-zA-Z]{1,2}\d{4}$').hasMatch(value);

  }
}
