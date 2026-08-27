import 'package:flutter/material.dart';
import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/screens/splash_screen.dart';

void main() {
  runApp(const TeknoganikHijauApp());
}

class TeknoganikHijauApp extends StatelessWidget {
  const TeknoganikHijauApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teknoganik Hijau',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
