// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/ecommerce_home_screen.dart';

void main() {
  runApp(const EcommerceHomeApp());
}

class EcommerceHomeApp extends StatelessWidget {
  const EcommerceHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechStore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
        useMaterial3: true,
      ),
      home: const EcommerceHomeScreen(),
    );
  }
}
