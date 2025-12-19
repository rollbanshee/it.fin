import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_textstyles.dart';

class UserNameSection extends StatelessWidget {
  final String fio;
  const UserNameSection({super.key, required this.fio});

  @override
  Widget build(BuildContext context) {
    return Text(
      fio,
      style: AppTextStyles.f24w600.copyWith(color: AppColors.mainPurple),
    );
  }
}
