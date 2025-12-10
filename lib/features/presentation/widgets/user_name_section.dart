import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_textstyles.dart';

class UserNameSection extends StatelessWidget {
  const UserNameSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Иванов Семен\nАлександрович',
      style: AppTextStyles.f24w600.copyWith(color: AppColors.mainPurple),
    );
  }
}
