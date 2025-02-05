

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';

import '../../../core/constants/text_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class VerifiedPillButton extends StatelessWidget {
  const VerifiedPillButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: pill, // Assuming green color
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: pill), // Assuming light green color
      ),
      child: Text(
        AppLocalizations.of(context)!.verified,
        style: TextStyle(color: booking_white,fontFamily: "Segoe UI"),
      ),
    );
    onTap: () {
    // Implement onTap functionality if needed
    };
  }
}
