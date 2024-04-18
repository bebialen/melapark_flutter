import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RequestOtpPage extends StatelessWidget {
  const RequestOtpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request otp screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/non-auth/verify-otp'),
          child: const Text('Go back to the Home screen'),
        ),
      ),
    );
  }
}
