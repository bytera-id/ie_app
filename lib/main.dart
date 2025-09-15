import 'package:flutter/material.dart';
import 'screens/onboarding_page.dart'; // <-- 1. Impor onboarding_page.dart

void main() {
  runApp(const InteriorApp());
}

class InteriorApp extends StatelessWidget {
  const InteriorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Interior Design',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFFDF7F2),
        fontFamily: 'Poppins',
      ),
      home: const OnboardingPage(), // <-- 2. Ganti menjadi OnboardingPage
    );
  }
}