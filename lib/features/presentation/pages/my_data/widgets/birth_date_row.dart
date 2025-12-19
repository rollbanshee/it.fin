import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class BirthDateRow extends StatelessWidget {
  final String birthDate;
  const BirthDateRow({super.key, required this.birthDate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            'Дата рождения: ',
            style: AppTextStyles.f16w600.copyWith(color: AppColors.mainPurple),
          ),
        ),
        Flexible(
          child: Text(
            '$birthDate г.',
            style: AppTextStyles.f16w600.copyWith(color: AppColors.mainPurple),
          ),
        ),
      ],
    );
  }
}
