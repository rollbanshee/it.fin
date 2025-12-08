import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:pinput/pinput.dart';

class AuthStepSms extends StatelessWidget {
  const AuthStepSms({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(50),
        Pinput(
          defaultPinTheme: PinTheme(
            padding: EdgeInsets.all(10),
            width: 60,
            textStyle: AppTextStyles.f48w700.copyWith(
              color: AppColors.mainPurple,
            ),
            decoration: BoxDecoration(
              border: BoxBorder.fromLTRB(
                bottom: BorderSide(color: AppColors.lightText, width: 2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
