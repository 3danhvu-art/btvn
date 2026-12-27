// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class NightSelector extends StatelessWidget {
  final int nights;
  final int minNights;
  final int maxNights;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const NightSelector({
    super.key,
    required this.nights,
    required this.minNights,
    required this.maxNights,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    final bool canDecrement = nights > minNights;
    final bool canIncrement = nights < maxNights;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepperButton(
          icon: Icons.remove_rounded,
          enabled: canDecrement,
          onTap: onDecrement,
          tooltip: 'Giảm số đêm',
        ),
        Container(
          constraints: const BoxConstraints(minWidth: 44),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            '$nights',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
        _StepperButton(
          icon: Icons.add_rounded,
          enabled: canIncrement,
          onTap: onIncrement,
          tooltip: 'Tăng số đêm',
        ),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final String tooltip;

  const _StepperButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: enabled ? const Color(0xFF0284C7) : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 20,
            color: enabled ? Colors.white : const Color(0xFF94A3B8),
          ),
        ),
      ),
    );
  }
}
