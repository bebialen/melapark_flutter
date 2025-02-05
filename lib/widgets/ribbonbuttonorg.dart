import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/widgets/Custom_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RibbonButtonOrg extends StatelessWidget {

  RibbonButtonOrg({Key? key,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
      return Container(
       // padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
        //height: 22,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 6),

        decoration: BoxDecoration(
          color: booking_green,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(15)),
          border: Border.all(color:booking_green ),
        ),
        child: Center(
          child: Text(AppLocalizations.of(context)!.verOrg,style: TextStyle(color: booking_white,fontSize: 16,fontFamily: "Segoe UI"),
            //      textAlign: TextAlign.right, // Align text to the right
          ),
        ),
    );
  }
}

