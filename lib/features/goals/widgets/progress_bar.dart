import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';

class ProgressBar extends StatelessWidget {
  final double toptoSumma;
  final double kerekSumma;
  ProgressBar({super.key, required this.kerekSumma, required this.toptoSumma});

  @override
  Widget build(BuildContext context) {
    double progress = (toptoSumma / kerekSumma).clamp(0.0, 1.0);
    return LinearProgressIndicator(
      value: progress,
      borderRadius: BorderRadius.circular(8),
      minHeight: 9,
      backgroundColor: AppColors.card,
      valueColor: AlwaysStoppedAnimation<Color>(
        toptoSumma != kerekSumma ? AppColors.primary : AppColors.success,
      ),
    );
  }
}
