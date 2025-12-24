import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';

import '../../../../../core/customs/app_button.dart';
import '../../../../../core/customs/app_container.dart';
import '../../../../../core/theme/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class FeedbackBanner extends StatelessWidget {
  final String email;
  final String phone;
  const FeedbackBanner({super.key, required this.email, required this.phone});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Обратная связь', style: AppTextStyles.f24w600),
        Gap(15),
        Stack(
          children: [
            Container(
              height: 210,
              alignment: Alignment.bottomCenter,
              foregroundDecoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppAssets.manLooksToPhone),
                  alignment: Alignment.bottomLeft,
                ),
              ),
              child: AppContainer(height: 164, width: width),
            ),
            Positioned(
              bottom: 16,
              right: 16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppButton(
                    width: width / 2.3,
                    onPress: () => AppConstants.openEmail(email),
                    type: ButtonType.white,
                    text: 'Написать',
                    borderColor: AppColors.border,
                  ),
                  Gap(10),
                  AppButton(
                    width: width / 2.3,
                    onPress: () => AppConstants.callPhone(phone),
                    text: 'Позвонить',
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
