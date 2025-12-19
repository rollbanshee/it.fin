import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/utils/app_text_input_formatter.dart';
import 'package:it_fin_cloaca/features/presentation/logic/auth_steps/auth_steps_cubit.dart';

import '../../../../../core/customs/app_textfield.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class AuthStepInfo extends StatelessWidget {
  const AuthStepInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthStepsCubit>();
    final nameController = authCubit.nameController;
    final dateController = authCubit.dateController;
    return Column(
      children: [
        Text(
          'Введите, пожалуйста,\nваше Имя и Дату рождения',
          textAlign: TextAlign.center,
          style: AppTextStyles.f16w600.copyWith(color: AppColors.lightText),
        ),
        Gap(70),
        AppTextField(
          controller: nameController,
          onChanged: authCubit.nameValidation,
          formatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[A-Za-zА-Яа-яЁё \-]')),
            LengthLimitingTextInputFormatter(50),
          ],
          hintText: 'Имя',
          keyboardType: TextInputType.text,
          errorText: authCubit.state.nameError,
        ),
        Gap(10),
        AppTextField(
          controller: dateController,
          onChanged: authCubit.dateValidation,
          formatters: [AppTextInputFormatter.dateMaskFormatter],
          hintText: 'Дата рождения',
          errorText: authCubit.state.dateError,
        ),
      ],
    );
  }
}
