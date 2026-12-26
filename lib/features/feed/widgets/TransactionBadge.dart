import 'package:digital_wallet/constants/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:digital_wallet/constants/AppColors.dart';

class TransactionBadge extends StatelessWidget {
  const TransactionBadge({super.key, required this.paused});
  final bool paused;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: paused ? AppColors.surface : AppColors.liveBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        paused ? "Pause" : "Live",
        style: TextStyle(
          color: paused ? AppColors.muted : AppColors.liveFg,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
