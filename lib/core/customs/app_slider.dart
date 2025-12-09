import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_textstyles.dart';

class AppSlider extends StatelessWidget {
  final double value;
  final double min;
  final double max;
  final int step;
  final String label;
  final String badge;
  final Function(double v) onChanged;
  const AppSlider({
    super.key,
    required this.min,
    required this.max,
    required this.step,
    required this.onChanged,
    required this.value,
    this.label = '',
    this.badge = '₽',
  });

  @override
  Widget build(BuildContext context) {
    final currentValue = value.round();
    final divisions = ((max - min) / step).round();

    return Column(
      children: [
        Row(
          children: [
            if (label.isNotEmpty) Text(label, style: AppTextStyles.f16w600),
            Expanded(
              child: Text(
                '$currentValue $badge',
                style: AppTextStyles.f18w600,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(trackHeight: 8),
          child: Slider(
            value: currentValue.toDouble(),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
            thumbColor: AppColors.slider,
            activeColor: AppColors.slider,
            inactiveColor: AppColors.border,
            padding: EdgeInsets.symmetric(vertical: 8),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                '${min.toStringAsFixed(0)} $badge',
                style: AppTextStyles.f12w500.copyWith(color: AppColors.shadow),
              ),
            ),
            Expanded(
              child: Text(
                '${max.toStringAsFixed(0)} $badge',
                style: AppTextStyles.f12w500.copyWith(color: AppColors.shadow),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
