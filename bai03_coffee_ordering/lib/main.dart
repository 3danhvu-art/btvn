// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/coffee_ordering_screen.dart';

void main() {
  runApp(const CoffeeOrderingApp());
}

class CoffeeOrderingApp extends StatelessWidget {
  const CoffeeOrderingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee House',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6D4C41)),
        useMaterial3: true,
      ),
      home: const CoffeeOrderingScreen(),
    );
  }
}
