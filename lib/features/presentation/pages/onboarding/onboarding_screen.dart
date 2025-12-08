// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/data/local/app_local.dart';
import 'package:it_fin_cloaca/core/router/go_router.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:it_fin_cloaca/features/presentation/logic/onboarding/onboarding_cubit.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../../../core/customs/app_policy_and_version.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listenWhen: (previous, current) => current.finished,
      listener: (context, state) async {
        await AppLocal.instance.setOnboardingShown(state.finished);
        router.refresh();
      },
      builder: (context, state) {
        final onboardingCubit = context.read<OnboardingCubit>();
        final pages = OnboardingCubit.pages;
        return Scaffold(
          backgroundColor: AppColors.mainPurple,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'IT-финансы',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.f36w700.copyWith(color: Colors.white),
                ).padding(vertical: 20),
                Container(
                  height: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(200),
                      bottomRight: Radius.circular(200),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.white.withOpacity(0), Colors.white],
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(200),
                        bottomRight: Radius.circular(200),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: PageView.builder(
                      controller: onboardingCubit.imgController,
                      itemCount: pages.length,
                      physics: NeverScrollableScrollPhysics(),
                      onPageChanged: onboardingCubit.setPage,
                      itemBuilder: (context, index) {
                        final page = pages[index];
                        final image = page['image']!;
                        return Image.asset(image, fit: BoxFit.contain);
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: onboardingCubit.textController,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: pages.length,
                    itemBuilder: (context, index) {
                      final page = pages[index];
                      final text = page['text']!;
                      return Center(
                        child: Text(
                          text,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.f40w700.copyWith(
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                AppButton(
                  onPress: () async => await onboardingCubit.nextPage(),
                  type: ButtonType.white,
                  text: onboardingCubit.isLast ? 'Начать' : 'Продолжить',
                ).padding(horizontal: 25),
                AppPolicyAndVersion(color: Colors.white).padding(all: 25),
              ],
            ),
          ),
        );
      },
    );
  }
}
