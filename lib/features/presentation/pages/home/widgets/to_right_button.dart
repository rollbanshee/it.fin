import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/customs/bouncing_button.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class ToRightButton extends StatelessWidget {
  final VoidCallback onPress;
  final String label;
  final IconData icon;
  final Color iconColor;
  final double size;
  const ToRightButton({
    super.key,
    required this.onPress,
    required this.label,
    this.icon = CupertinoIcons.right_chevron,
    this.iconColor = AppColors.mainPurple,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return BouncingButton(
      onPress: onPress,
      child: AppContainer(
        innerPadding: EdgeInsets.symmetric(horizontal: 25),
        height: 70,
        radius: 18,
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.f16w600.copyWith(
                  color: AppColors.mainPurple,
                ),
              ),
            ),
            Gap(10),
            Icon(icon, color: iconColor, size: size),
          ],
        ),
      ),
    );
  }
}
