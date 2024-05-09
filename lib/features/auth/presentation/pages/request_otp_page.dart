import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/text_constants.dart';

class RequestOtpPage extends StatelessWidget {
  const RequestOtpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(reqOtp)),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/non-auth/verify-otp'),
          child: const Text(goHome),
        ),
      ),
    );
  }
}
