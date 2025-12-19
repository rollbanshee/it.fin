import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/customs/bouncing_button.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class AgreementCheckbox extends StatelessWidget {
  final bool value;
  final bool disabled;
  final VoidCallback onPress;
  const AgreementCheckbox({
    super.key,
    required this.value,
    required this.onPress,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return BouncingButton(
      onPress: onPress,
      isDisabled: disabled,
      child: AppContainer(
        shadowOn: false,
        radius: 18,
        innerPadding: EdgeInsets.symmetric(horizontal: 25, vertical: 18),
        child: Row(
          children: [
            Icon(
              value
                  ? CupertinoIcons.checkmark_square_fill
                  : CupertinoIcons.square,
              color: AppColors.mainPurple,
              size: 32,
            ),
            Gap(25),
            Expanded(
              child: Text(
                'Я ознакомлен и согласен с условиями займа',
                style: AppTextStyles.f16w600.copyWith(
                  color: AppColors.mainPurple,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
