import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/customs/bouncing_button.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class GetNotifsCheckbox extends StatelessWidget {
  final bool value;
  final VoidCallback onPress;
  const GetNotifsCheckbox({
    super.key,
    required this.value,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return BouncingButton(
      onPress: onPress,
      child: AppContainer(
        shadowOn: false,
        radius: 18,
        innerPadding: EdgeInsets.symmetric(horizontal: 25, vertical: 18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Получать уведомления',
                style: AppTextStyles.f16w600.copyWith(
                  color: AppColors.mainPurple,
                  height: 1.2,
                ),
              ),
            ),
            Gap(25),
            Icon(
              value
                  ? CupertinoIcons.checkmark_square_fill
                  : CupertinoIcons.square,
              color: AppColors.mainPurple,
              size: 32,
            ),
          ],
        ),
      ),
    );
  }
}
