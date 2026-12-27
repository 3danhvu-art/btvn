// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/employee_card_screen.dart';

void main() {
  runApp(const EmployeeCardApp());
}

class EmployeeCardApp extends StatelessWidget {
  const EmployeeCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Employee Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1D4ED8)),
        useMaterial3: true,
      ),
      home: const EmployeeCardScreen(),
    );
  }
}
