import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/non-auth'),
          child: const Text('Go back to the Home screen'),
        ),
      ),
    );
  }
}
