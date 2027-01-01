import 'package:flutter/material.dart';

import 'package:medicare/core/widgets/common_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => ScreenShell(
    title: 'Welcome Back',
    child: PageBody(
      children: [
        const SizedBox(height: 35),
        const Icon(Icons.medication, size: 65, color: Color(0xFF5368D8)),
        const SizedBox(height: 20),
        const Text(
          'Welcome back!',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const Text('Continue to your medicine schedule.'),
        const SizedBox(height: 25),
        InfoCard(
          child: Column(
            children: [
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.mail),
                ),
              ),
              const SizedBox(height: 16),
              primaryButton(
                'Continue',
                () => Navigator.pushReplacementNamed(context, '/home'),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pushNamed(context, '/register'),
          child: const Text('Create a new profile'),
        ),
      ],
    ),
  );
}
