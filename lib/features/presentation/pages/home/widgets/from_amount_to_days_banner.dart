import 'package:flutter/material.dart';

import '../../../../../core/theme/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class FromAmountToDaysBanner extends StatelessWidget {
  final String minAmount;
  final String minTerm;
  const FromAmountToDaysBanner({
    super.key,
    required this.minAmount,
    required this.minTerm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      alignment: Alignment.bottomCenter,
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: AssetImage(AppAssets.manLooksAway),
          alignment: Alignment.bottomRight,
          fit: BoxFit.fitHeight,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: AppColors.mainPurple,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: Text(
                'от $minAmount ₽',
                style: AppTextStyles.f40w700.copyWith(
                  color: Colors.white,
                  height: 1,
                ),
              ),
            ),
            Flexible(
              child: Text(
                'до $minTerm дней',
                style: AppTextStyles.f20w700.copyWith(
                  color: Colors.white,
                  height: 2.7,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
