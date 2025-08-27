import 'dart:async';
import 'package:flutter/material.dart';

import 'onbording.dart';


class SplashScreen extends StatefulWidget {
  static const route = '/';
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, OnboardingScreen.route);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.1, -0.4),
                  radius: 1,
                  colors: [Color(0xFF0E1225), Color(0xFF080912)],
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.auto_awesome, size: 84, color: Color(0xFF6AE3FF)),
                SizedBox(height: 16),
                Text('AceTime', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Opacity(opacity: 0.7, child: Text('AI-Powered Communication')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}