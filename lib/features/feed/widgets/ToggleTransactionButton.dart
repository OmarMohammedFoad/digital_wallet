import 'package:flutter/material.dart';
import 'package:digital_wallet/constants/AppColors.dart';
class ToggleTransactionButton extends StatelessWidget {
  final VoidCallback _voidCallback;
  final bool active;

  const ToggleTransactionButton({
    super.key,
    required this._voidCallback,
    required this.active,
  });

  Widget build(BuildContext context) {
    return ToggleButtons(
      isSelected: [active],

      children: [
        OutlinedButton.icon(
          onPressed: _voidCallback,
          icon: active
              ? const Icon(Icons.pause, size: 16)
              : const Icon(Icons.start, size: 16, color: AppColors.surface),
          label: active
              ? const Text('Pause')
              : const Text(
                  'Resume',
                  style: TextStyle(color: AppColors.surface),
                ),
          style: OutlinedButton.styleFrom(
            backgroundColor: active ? AppColors.surface : AppColors.positive,
            foregroundColor: AppColors.ink,
            minimumSize: const Size(0, 44),
            side: const BorderSide(color: AppColors.outline),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }
}
