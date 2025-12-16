import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/features/presentation/logic/user_manage/app_service_cubit.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../widgets/user_name_section.dart';
import 'containers/active_loan_container.dart';
import 'widgets/feedback_banner.dart';
import '../../widgets/to_right_button.dart';
import '../../widgets/top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TopBar(),
                Gap(30),
                UserNameSection(),
                ActiveLoanContainer().padding(top: 30),
                // CalculatorContainer(),
                Gap(15),
                ToRightButton(
                  label: 'График платежей',
                  onPress: () => context.push(AppRoutes.paymentSchedule),
                  icon: Icons.calendar_month_outlined,
                  size: 32,
                  iconColor: AppColors.border,
                ),
                Gap(10),
                ToRightButton(
                  label: 'Настройки',
                  onPress: () => context.push(AppRoutes.settings),
                ),
                Gap(10),
                ToRightButton(
                  label: 'Мои данные',
                  onPress: () => context.push(AppRoutes.myData),
                ),
                Gap(10),
                ToRightButton(
                  label: 'Условия займа',
                  onPress: () => context.push(AppRoutes.loanTerms),
                ),
                Gap(10),
                ToRightButton(
                  label: 'О нас',
                  onPress: () {},
                  // => context.push(AppRoutes.aboutUs),
                ),
                Gap(10),
                ToRightButton(
                  label: 'Документы',
                  onPress: () => context.push(AppRoutes.documents),
                ),
                Gap(40),
                AppButton(
                  onPress: () => context.read<UserManageCubit>().logOut(),
                  text: 'Выйти из профиля',
                ),
                Gap(40),
                FeedbackBanner(),
                Gap(40),
                AppPolicyAndVersion(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
