import 'package:flutter/material.dart';

import 'package:medicare/core/constants/app_colors.dart';

import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/register');
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.primary,
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Icon(
              Icons.medication,
              size: 52,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'MediCare',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your daily medicine companion',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 35),
          const SizedBox(
            width: 120,
            child: LinearProgressIndicator(
              color: AppColors.mint,
              backgroundColor: Colors.white24,
            ),
          ),
        ],
      ),
    ),
  );
}
