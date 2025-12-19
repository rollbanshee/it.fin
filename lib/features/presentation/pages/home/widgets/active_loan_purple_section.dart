import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class ActiveLoanPurpleSection extends StatelessWidget {
  final String loanNumber;
  final String mainDebt;
  const ActiveLoanPurpleSection({
    super.key,
    required this.loanNumber,
    required this.mainDebt,
  });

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
                  loanNumber,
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
                  '$mainDebt ₽',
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
