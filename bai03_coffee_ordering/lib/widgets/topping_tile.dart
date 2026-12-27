// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/coffee_order_models.dart';
import '../utils/coffee_price_calculator.dart';

class ToppingTile extends StatelessWidget {
  final ToppingOption topping;
  final bool isSelected;
  final ValueChanged<bool> onChanged;

  const ToppingTile({
    super.key,
    required this.topping,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isSelected),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFF8E1) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFD97706)
                : const Color(0xFFE7DDD5),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              key: Key('topping_${topping.id}'),
              value: isSelected,
              activeColor: const Color(0xFF6D4C41),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              onChanged: (value) => onChanged(value ?? false),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                topping.name,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: const Color(0xFF3E2723),
                ),
              ),
            ),
            Text(
              '+${formatVnd(topping.price)}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isSelected
                    ? const Color(0xFFB45309)
                    : const Color(0xFF795548),
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
