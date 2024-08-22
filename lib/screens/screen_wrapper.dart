import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ScreenWrapper extends StatelessWidget {
  final Widget child;
  final Locale systemLanguage;

  const ScreenWrapper({Key? key, required this.child, required this.systemLanguage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Print the system language
    print('''
===============================================================
                     SYSTEM LANGUAGE DETECTED
===============================================================
                 System Language: $systemLanguage
===============================================================
''');

    return child;
  }
}
