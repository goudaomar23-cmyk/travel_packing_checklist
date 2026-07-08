import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomProgressBar extends StatelessWidget {
  final double progress;

  const CustomProgressBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Packing Progress',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            Text(
              '${(progress * 100).toInt()}%',
              style: TextStyle(
                color: progress == 1.0
                    ? AppColors.accentGold
                    : AppColors.accentTeal,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.primaryDark,
            color: progress == 1.0
                ? AppColors.accentGold
                : AppColors.accentTeal,
            minHeight: 8,
          ),
        ),
      ],
    );
  }
}
