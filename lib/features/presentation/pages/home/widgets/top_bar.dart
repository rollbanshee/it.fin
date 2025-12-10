import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class TopBar extends StatelessWidget {
  final bool canBack;
  const TopBar({super.key, this.canBack = false});

  @override
  Widget build(BuildContext context) {
    return canBack
        ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: Icon(
                  CupertinoIcons.chevron_left,
                  color: AppColors.mainPurple,
                ),
                visualDensity: VisualDensity.compact,
              ),
              Text(
                'IT-финансы',
                style: AppTextStyles.f18w700.copyWith(
                  color: AppColors.mainPurple,
                ),
              ),
              Gap(48),
            ],
          )
        : Text(
            'IT-финансы',
            style: AppTextStyles.f18w700.copyWith(color: AppColors.mainPurple),
          );
  }
}
