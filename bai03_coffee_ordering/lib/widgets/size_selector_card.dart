// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/coffee_order_models.dart';
import '../utils/coffee_price_calculator.dart';

class SizeSelectorCard extends StatelessWidget {
  final DrinkSizeOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const SizeSelectorCard({
    super.key,
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: Key('size_${option.code}'),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4E342E) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF4E342E)
                : const Color(0xFFD7CCC8),
            width: isSelected ? 2 : 1.2,
          ),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: Color.fromRGBO(78, 52, 46, 0.24),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ]
              : const [],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              option.code,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: isSelected ? Colors.white : const Color(0xFF3E2723),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              formatVnd(option.price),
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? const Color(0xFFFFE0B2)
                    : const Color(0xFF8D6E63),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
