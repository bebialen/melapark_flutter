import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/constants/text_constants.dart';

class CustomToggleButton extends StatefulWidget {
  final bool isGreenToggle;
  final ValueChanged<bool>? onChanged;
  final String text;

  const CustomToggleButton({
    Key? key,
    required this.isGreenToggle,
    this.onChanged,required this.text  //string cant be null so we are giving a required
  }) : super(key: key);

  @override
  _CustomToggleButtonState createState() => _CustomToggleButtonState();
}

class _CustomToggleButtonState extends State<CustomToggleButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged?.call(!widget.isGreenToggle);
      },
      child: Container(
        width: 100,
        height: 50,
        decoration: BoxDecoration(
          color: widget.isGreenToggle ? green : booking_grey,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(widget.text ,
            style: TextStyle(color: booking_white),
          ),
        ),
      ),
    );
  }
}

class PillContainerWithSwitches extends StatefulWidget {
  @override
  _PillContainerWithSwitchesState createState() =>
      _PillContainerWithSwitchesState();
}

class _PillContainerWithSwitchesState extends State<PillContainerWithSwitches> {
  bool isYesToggled = true;
  bool isNoToggled = false; // Starting with "Yes" toggled on

  void _onToggled(bool isGreenToggle) {
    setState(() {
      // Update toggled states based on which button is pressed
      if (isGreenToggle) {
        isYesToggled = true;
        isNoToggled = false;
      } else {
        isYesToggled = false;
        isNoToggled = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 225,
      decoration: BoxDecoration(
        color: booking_grey500,
        borderRadius: BorderRadius.circular(40),
      ),
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CustomToggleButton(
                isGreenToggle: isYesToggled,
                text:AppLocalizations.of(context)!.smallYes,
                onChanged: (value) {
                  _onToggled(true); // Notify when "Yes" button is pressed
                },
              ),
              SizedBox(width:5),
              CustomToggleButton(
                isGreenToggle: isNoToggled,
                text: AppLocalizations.of(context)!.smallNo,

                onChanged: (value) {
                  _onToggled(false); // Notify when "No" button is pressed
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
