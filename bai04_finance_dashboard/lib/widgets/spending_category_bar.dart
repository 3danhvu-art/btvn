// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/finance_models.dart';

class SpendingCategoryBar extends StatelessWidget {
  final SpendingCategory category;

  const SpendingCategoryBar({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final int remaining = (100 - category.percentage).clamp(0, 100);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          Row(
            children: [
              Icon(category.icon, size: 17, color: category.color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  category.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
              Text(
                '${category.percentage}%',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: category.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 10,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                if (category.percentage > 0)
                  Expanded(
                    flex: category.percentage,
                    child: Container(
                      decoration: BoxDecoration(
                        color: category.color,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                if (remaining > 0) Spacer(flex: remaining),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
