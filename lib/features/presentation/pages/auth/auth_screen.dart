// ignore_for_file: use_build_context_synchronously

import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/customs/global_message.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:it_fin_cloaca/features/presentation/logic/auth_steps/auth_steps_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/timer/timer_cubit.dart';
import 'package:styled_widget/styled_widget.dart';

import 'widgets/auth_step_info.dart';
import 'widgets/auth_step_phone.dart';
import 'widgets/auth_step_sms.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthStepsCubit>();
    final timerCubit = context.read<TimerCubit>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: SafeArea(
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 25),
                  child: BlocConsumer<AuthStepsCubit, AuthStepsState>(
                    listenWhen: (prev, curr) =>
                        prev.effect != curr.effect || curr.error.isNotEmpty,
                    listener: (context, state) async {
                      if (state.error.isNotEmpty) {
                        GlobalMessage.error(state.error);
                        return;
                      }
                      switch (state.effect) {
                        case AuthEffect.startTimerAndGoSms:
                          timerCubit.start();
                          authCubit.goToPage(1);
                        case AuthEffect.startTimerOnly:
                          timerCubit.start();
                        case AuthEffect.goToReg:
                          authCubit.goToPage(2);
                        case AuthEffect.loggedIn:
                          if (context.mounted) {
                            context.go(AppRoutes.home);
                          }
                        default:
                      }
                    },
                    builder: (context, state) {
                      final pages = [
                        AuthStepPhone(),
                        AuthStepSms(),
                        AuthStepInfo(),
                      ];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Visibility(
                            visible: state.currentPage == 1 && !state.loading,
                            replacement: Gap(48),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: IconButton(
                                onPressed: () => authCubit.goToPage(0),
                                icon: Icon(
                                  CupertinoIcons.left_chevron,
                                  color: AppColors.mainPurple,
                                ),
                              ),
                            ),
                          ),
                          Gap(35),
                          Text(
                            'IT-финансы',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.f36w700.copyWith(
                              color: AppColors.mainPurple,
                            ),
                          ),
                          Gap(70),
                          ExpandablePageView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            controller: authCubit.pageController,
                            itemCount: pages.length,
                            itemBuilder: (context, index) {
                              return pages[index].padding(horizontal: 25);
                            },
                          ),
                          Spacer(),
                          Gap(35),
                          if (state.currentPage == 1)
                            BlocBuilder<TimerCubit, TimerState>(
                              builder: (context, tstate) {
                                return Expanded(
                                  flex: 2,
                                  child: Column(
                                    children: [
                                      if (tstate.isRunning) ...[
                                        Text(
                                          tstate.formattedText,
                                          textAlign: TextAlign.center,
                                          style: AppTextStyles.f16w600.copyWith(
                                            color: AppColors.lightText,
                                          ),
                                        ),
                                        Gap(35),
                                      ],
                                      Spacer(),
                                      if (!tstate.isRunning)
                                        AppButton(
                                          text: 'Отправить код повторно',
                                          onPress: authCubit.resendCode,
                                          isLoading: state.resendLoading,
                                          color: AppColors.lightGray,
                                          loadingColor: Colors.black,
                                          textColor: Colors.black,
                                        ).padding(horizontal: 25),
                                      Gap(15),
                                    ],
                                  ),
                                );
                              },
                            ),
                          AppButton(
                            text: 'Войти / Зарегистрироваться',
                            disabled: authCubit.checkDisabled(),
                            isLoading: state.loading,
                            onPress: authCubit.onPressed,
                          ).padding(horizontal: 25),
                          Gap(35),
                          AppPolicyAndVersion().padding(horizontal: 25),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
