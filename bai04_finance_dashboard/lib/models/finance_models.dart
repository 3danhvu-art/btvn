// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class SpendingCategory {
  final String name;
  final int percentage;
  final Color color;
  final IconData icon;

  const SpendingCategory({
    required this.name,
    required this.percentage,
    required this.color,
    required this.icon,
  });

  static const List<SpendingCategory> defaults = [
    SpendingCategory(
      name: 'Ăn uống',
      percentage: 40,
      color: Color(0xFF2563EB),
      icon: Icons.restaurant_rounded,
    ),
    SpendingCategory(
      name: 'Mua sắm',
      percentage: 30,
      color: Color(0xFF7C3AED),
      icon: Icons.shopping_bag_rounded,
    ),
    SpendingCategory(
      name: 'Di chuyển',
      percentage: 20,
      color: Color(0xFF0D9488),
      icon: Icons.directions_car_rounded,
    ),
    SpendingCategory(
      name: 'Khác',
      percentage: 10,
      color: Color(0xFFF59E0B),
      icon: Icons.category_rounded,
    ),
  ];
}

class RecentTransaction {
  final String title;
  final String timeLabel;
  final int amount;
  final bool isIncome;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const RecentTransaction({
    required this.title,
    required this.timeLabel,
    required this.amount,
    required this.isIncome,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });

  static const List<RecentTransaction> defaults = [
    RecentTransaction(
      title: 'Ăn trưa',
      timeLabel: 'Hôm nay',
      amount: 150000,
      isIncome: false,
      icon: Icons.restaurant_rounded,
      iconColor: Color(0xFFEA580C),
      iconBgColor: Color(0xFFFFF7ED),
    ),
    RecentTransaction(
      title: 'Nhận lương',
      timeLabel: 'Hôm qua',
      amount: 15000000,
      isIncome: true,
      icon: Icons.account_balance_wallet_rounded,
      iconColor: Color(0xFF16A34A),
      iconBgColor: Color(0xFFF0FDF4),
    ),
    RecentTransaction(
      title: 'Mua sắm',
      timeLabel: 'Hôm qua',
      amount: 500000,
      isIncome: false,
      icon: Icons.shopping_bag_rounded,
      iconColor: Color(0xFF7C3AED),
      iconBgColor: Color(0xFFF5F3FF),
    ),
  ];
}
