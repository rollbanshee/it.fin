import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_textfield.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';
import '../../../../../core/utils/app_text_input_formatter.dart';
import '../../../logic/auth_steps/auth_steps_cubit.dart';

class AuthStepPhone extends StatelessWidget {
  const AuthStepPhone({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthStepsCubit>();
    final phoneController = authCubit.phoneController;
    return Column(
      children: [
        Text(
          'Введите номер телефона и мы\nотправим вам СМС с кодом.',
          textAlign: TextAlign.center,
          style: AppTextStyles.f16w600.copyWith(color: AppColors.lightText),
        ),
        Gap(70),
        AppTextField(
          controller: phoneController,
          onChanged: authCubit.phoneValidation,
          label: 'Номер телефона',
          hintText: '+7',
          formatters: [AppTextInputFormatter.phoneMaskFormatter],
          errorText: authCubit.state.phoneError,
        ),
      ],
    );
  }
}
