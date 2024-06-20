import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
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


  String _validation = '';
  String valueNum = '';


  @override
  Widget build(BuildContext context) {
    final vehNum = AppLocalizations.of(context)!.vehNum;
    final forExample = AppLocalizations.of(context)!.forExample;
    final screenWidth = MediaQuery.of(context).size.width;



    print('================the value of number is  ${valueNum} ===========');
    return Container(

      child: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            // decoration: BoxDecoration(color: Colors.green),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                Container(
                  child: Text.rich(


                    TextSpan(
                      text: '$vehNum ',
                      style: TextStyle(fontFamily: 'Montserrat', ), // Common style for all text
                      children: <TextSpan>[
                        TextSpan(text: '('),
                        TextSpan(text: '$forExample ',style: TextStyle(fontStyle: FontStyle.italic,fontFamily: 'Montserrat',)),
                        TextSpan(
                          text: licenseNum,
                          style: TextStyle(color: Colors.deepPurple,fontFamily: 'Montserrat',),
                          // Style for licenseNum
                        ),
                        TextSpan(
                          text: ')', // Closing parenthesis
                        ),
                      ],
                    ),
                  ),
                )

              ],
            ),
          ),
          SizedBox(height: 20),


          Container(

            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    textCapitalization: TextCapitalization.characters,
                    inputFormatters: [


                    ],

                    onChanged: (val) {
                      if (val.length == 4) {
                        if (_validateStateCode(val)) {
                          // FocusScope.of(context).nextFocus();
                        }
                      }
                      context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo(val));
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {

                        setState(() {
                          _validation = AppLocalizations.of(context)!.valNum;
                        });
                        return '';
                      }
                      if (!_validateStateCode(value)) {
                        setState(() {
                          _validation = "Invalid Vehicle number format";
                        });
                        return '';
                      }
                      setState(() {
                        _validation = ''; // Clear error message when valid
                      });
                      return null;
                    },
                    controller: widget.controller1,
                    maxLength: 10,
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

              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _validation,
                style: TextStyle(color: Colors.red, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  bool _validateStateCode(String value) {
    // Example: "TN78XV9000" - must follow the pattern of 2 letters, 2 digits, 2 letters, and 4 digits
    return RegExp(r'^[a-zA-Z]{2}\d{2}[a-zA-Z]{1,2}\d{4}$').hasMatch(value);
  }}


class VehicleNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.toUpperCase();

    // Remove existing dashes to avoid confusion while formatting
    text = text.replaceAll('-', '');

    StringBuffer buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i == 2 || i == 4 || i == 6) {
        buffer.write('-');
      }
      buffer.write(text[i]);
    }

    String formatted = buffer.toString();

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}