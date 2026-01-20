import 'package:flutter/material.dart';
// Pastikan nama project 'quran_application' sesuai dengan yang ada di pubspec.yaml
import 'package:quran_application/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Al-Quran Digital',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      // SplashScreen akan muncul pertama kali selama beberapa detik
      home: const SplashScreen(), 
    );
  }
}