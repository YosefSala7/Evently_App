import 'package:evently/core/routes/app_routes.dart';
import 'package:flutter/material.dart';

class SignUpView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.signInRoute);
          },
          child: const Text('Go to Sign In'),
        ),
      ),
    );
  }
}