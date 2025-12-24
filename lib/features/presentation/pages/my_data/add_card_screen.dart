// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/utils/app_text_input_formatter.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/home/home_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/my_data/my_data_cubit.dart';

import '../../../../core/customs/app_textfield.dart';
import '../../../../core/theme/app_textstyles.dart';
import '../../widgets/top_bar.dart';

class AddCardScreen extends StatelessWidget {
  const AddCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final myDataCubit = context.read<MyDataCubit>();
    final homeCubit = context.read<HomeCubit>();
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: PopScope(
        onPopInvoked: (didPop) {
          if (didPop) {
            myDataCubit.clearAddCardForm();
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: BlocConsumer<MyDataCubit, MyDataState>(
                listenWhen: (previous, current) =>
                    previous.user.cards != current.user.cards,
                listener: (context, state) {
                  homeCubit.refreshUser(user: state.user);
                  context.pop();
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TopBar(canBack: true),
                      Spacer(),
                      Text(
                        'Введите данные вашей карты',
                        style: AppTextStyles.f18w600.copyWith(
                          color: AppColors.lightText,
                        ),
                      ),
                      Gap(15),
                      AppTextField(
                        vpadding: 20,
                        controller: myDataCubit.cardNumberController,
                        hintText: '0000 0000 0000 0000',
                        formatters: [AppTextInputFormatter.cardNumberFormatter],
                      ),
                      Gap(15),
                      Row(
                        children: [
                          Expanded(
                            child: AppTextField(
                              vpadding: 20,
                              controller: myDataCubit.cardDateController,
                              hintText: 'MM/YY',
                              formatters: [
                                AppTextInputFormatter.cardDateFormatter,
                              ],
                            ),
                          ),
                          Gap(15),
                          Expanded(
                            child: AppTextField(
                              vpadding: 20,
                              controller: myDataCubit.cardCVCController,
                              hintText: 'CVC',
                              obscureText: true,
                              formatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(3),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Gap(50),
                      AppButton(
                        height: 70,
                        radius: 18,
                        text: 'Сохранить',
                        borderColor: AppColors.border,
                        type: ButtonType.purple,
                        isLoading: state.saveCardLoading,
                        disabled: !state.isSaveCardButtonEnabled,
                        onPress: () => myDataCubit.addCard(),
                      ),
                      Spacer(flex: 2),
                      Gap(30),
                      AppPolicyAndVersion(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
