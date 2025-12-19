import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

import '../../../core/customs/app_container.dart';
import '../../../core/customs/bouncing_button.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_textstyles.dart';

class ToRightButton extends StatelessWidget {
  final String label;
  final String? rightLabel;
  final Widget? wid;
  final VoidCallback? onPress;
  final IconData icon;
  final Color iconColor;
  final double size;
  final bool isActive;
  final bool buttonDisabled;
  final EdgeInsets? innerPadding;
  final double? height;
  const ToRightButton({
    super.key,
    this.label = '',
    this.onPress,
    this.icon = CupertinoIcons.right_chevron,
    this.iconColor = AppColors.mainPurple,
    this.size = 24,
    this.wid,
    this.rightLabel,
    this.isActive = true,
    this.buttonDisabled = false,
    this.innerPadding,
    this.height = 70,
  });

  @override
  Widget build(BuildContext context) {
    return BouncingButton(
      onPress: onPress,
      isDisabled: !isActive || buttonDisabled,
      child: AppContainer(
        innerPadding: innerPadding ?? EdgeInsets.symmetric(horizontal: 25),
        shadowOn: false,
        height: height,
        radius: 18,
        child: Row(
          children: [
            if (wid != null) ...[wid!, Gap(20)],
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.f16w600.copyWith(
                  color: isActive
                      ? AppColors.mainPurple
                      : AppColors.lightPurpleText,
                ),
              ),
            ),
            Gap(10),
            rightLabel != null
                ? Expanded(
                    child: Text(
                      rightLabel!,
                      textAlign: TextAlign.end,
                      style: AppTextStyles.f16w600.copyWith(
                        color: isActive
                            ? AppColors.mainPurple
                            : AppColors.lightPurpleText,
                      ),
                    ),
                  )
                : Icon(icon, color: iconColor, size: size),
          ],
        ),
      ),
    );
  }
}
