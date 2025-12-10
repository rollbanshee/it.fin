import 'package:flutter/material.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';

import '../theme/app_textstyles.dart';

class AppPolicyAndVersion extends StatelessWidget {
  final Color color;
  const AppPolicyAndVersion({super.key, this.color = AppColors.mainBlack});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Политика конфиденциальности',
          style: AppTextStyles.f11w600.copyWith(
            color: color,
            decoration: TextDecoration.underline,
            decorationColor: color,
            height: 1.5,
            decorationThickness: 2,
          ),
        ),
        Text(
          'Политика в отношении обработки персональных данных',
          style: AppTextStyles.f11w600.copyWith(
            color: color,
            decoration: TextDecoration.underline,
            decorationColor: color,
            height: 1.5,
            decorationThickness: 2,
          ),
        ),
        Text(
          'Версия приложения: 0.0.00 (000000000)',
          style: AppTextStyles.f11w600.copyWith(height: 1.5, color: color),
        ),
      ],
    );
  }
}
