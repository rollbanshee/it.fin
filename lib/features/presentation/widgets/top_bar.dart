import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_textstyles.dart';

class TopBar extends StatelessWidget {
  final bool canBack;
  final String? label;
  const TopBar({super.key, this.canBack = false, this.label});

  @override
  Widget build(BuildContext context) {
    if (canBack) {
      return label == null
          ? Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: () => context.pop(),
                borderRadius: BorderRadius.circular(32),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      CupertinoIcons.left_chevron,
                      color: AppColors.mainPurple,
                    ),
                    Gap(20),
                    Text(
                      'IT-финансы',
                      style: AppTextStyles.f18w700.copyWith(
                        color: AppColors.mainPurple,
                      ),
                    ).padding(right: 8),
                  ],
                ).padding(vertical: 4),
              ),
            )
          : Row(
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
                  label!,
                  style: AppTextStyles.f18w700.copyWith(
                    color: AppColors.mainPurple,
                  ),
                ),
                Gap(48),
              ],
            );
    } else {
      return Text(
        label ?? 'IT-финансы',
        style: AppTextStyles.f18w700.copyWith(color: AppColors.mainPurple),
      );
    }
  }
}
