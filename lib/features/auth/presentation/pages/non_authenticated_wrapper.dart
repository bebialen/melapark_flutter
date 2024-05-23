import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/text_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NonAuthenticatedWrapper extends StatelessWidget {
  const NonAuthenticatedWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text(AppLocalizations.of(context)!.notLog),
            ElevatedButton(
              onPressed: () {
                // Navigate to login screen or handle authentication logic
                // For example:
                context.go('/non-auth');
              },
              child:  Text(AppLocalizations.of(context)!.logIn),
            ),
          ],
        ),
      ),
    );
  }
}
