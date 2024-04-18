import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NonAuthenticatedWrapper extends StatelessWidget {
  const NonAuthenticatedWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("You are not logged in."),
            ElevatedButton(
              onPressed: () {
                // Navigate to login screen or handle authentication logic
                // For example:
                context.go('/non-auth');
              },
              child: const Text('Log In'),
            ),
          ],
        ),
      ),
    );
  }
}
