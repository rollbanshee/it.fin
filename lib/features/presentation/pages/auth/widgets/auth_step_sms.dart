import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:pinput/pinput.dart';

import '../../../logic/auth_steps/auth_steps_cubit.dart';

class AuthStepSms extends StatelessWidget {
  const AuthStepSms({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthStepsCubit>();
    final smsController = authCubit.smsController;
    return Column(
      children: [
        Gap(50),
        Pinput(
          controller: smsController,
          onChanged: authCubit.smsValidation,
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
