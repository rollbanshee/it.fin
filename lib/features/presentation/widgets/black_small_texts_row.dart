import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/theme/app_textstyles.dart';

class BlackSmallTextsRow extends StatelessWidget {
  final String title1;
  final String title2;
  const BlackSmallTextsRow({
    super.key,
    required this.title1,
    required this.title2,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title1, style: AppTextStyles.f11w700.copyWith(height: 1)),
        Gap(10),
        Expanded(
          child: Text(
            title2,
            textAlign: TextAlign.end,
            style: AppTextStyles.f11w500.copyWith(height: 1),
          ),
        ),
      ],
    );
  }
}
