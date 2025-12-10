import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class ActiveLoanPurpleSection extends StatelessWidget {
  const ActiveLoanPurpleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      bgColor: AppColors.mainPurple,
      borderColor: Colors.transparent,
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Активный займ',
                style: AppTextStyles.f16w600.copyWith(color: Colors.white),
              ),
              Gap(10),
              Expanded(
                child: Text(
                  '00-000-00',
                  textAlign: TextAlign.end,

                  style: AppTextStyles.f16w600.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
          Gap(10),
          Row(
            children: [
              Text(
                'Основной долг',
                style: AppTextStyles.f14w600.copyWith(color: Colors.white),
              ),
              Gap(10),
              Expanded(
                child: Text(
                  '27 000 ₽',
                  textAlign: TextAlign.end,
                  style: AppTextStyles.f32w600.copyWith(
                    color: Colors.white,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
