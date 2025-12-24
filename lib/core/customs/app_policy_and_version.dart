import 'package:flutter/material.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/data/models/app_info/app_info_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../di/get_it.dart';
import '../theme/app_textstyles.dart';

class AppPolicyAndVersion extends StatelessWidget {
  final Color color;
  const AppPolicyAndVersion({super.key, this.color = AppColors.mainBlack});

  @override
  Widget build(BuildContext context) {
    final appInfo = getIt<AppInfoRepo>().cached ?? AppInfoModel();
    return Column(
      children: [
        GestureDetector(
          onTap: () =>
              AppConstants.urlNavigate(context, appInfo.privacyPolicyUrl),
          child: Text(
            'Политика конфиденциальности',
            style: AppTextStyles.f11w600.copyWith(
              color: color,
              decoration: TextDecoration.underline,
              decorationColor: color,
              height: 2,
              decorationThickness: 2,
            ),
          ),
        ),
        GestureDetector(
          onTap: () =>
              AppConstants.urlNavigate(context, appInfo.personalDataUrl),
          child: Text(
            'Политика в отношении обработки персональных данных',
            style: AppTextStyles.f11w600.copyWith(
              color: color,
              decoration: TextDecoration.underline,
              decorationColor: color,
              height: 2,
              decorationThickness: 2,
            ),
          ),
        ),
        Text(
          'Версия приложения: 0.0.00',
          style: AppTextStyles.f11w600.copyWith(height: 2, color: color),
        ),
      ],
    );
  }
}
