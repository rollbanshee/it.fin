import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/home/home_cubit.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../../../core/error/app_exception.dart';
import '../../widgets/user_name_section.dart';
import 'containers/active_loan_container.dart';
import 'containers/calculator_container.dart';
import 'widgets/feedback_banner.dart';
import '../../widgets/to_right_button.dart';
import '../../widgets/top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.read<HomeCubit>();
    final email = homeCubit.appInfo.contacts.email;
    final phone = homeCubit.appInfo.contacts.phoneNumber;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator.adaptive(
          onRefresh: () => homeCubit.getUser(),
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: BlocConsumer<HomeCubit, HomeState>(
                    listenWhen: (previous, current) =>
                        current.error != null || current.logOut,
                    listener: (context, state) {
                      final error = state.error;
                      if (error != null &&
                          error.type == AppErrorType.unauthorized) {
                        homeCubit.logOut();
                        return;
                      }
                      if (state.logOut) {
                        context.go(AppRoutes.auth);
                      }
                    },
                    builder: (context, state) {
                      final user = state.user;
                      final fio = user.fio;
                      final order = user.order;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TopBar(),
                          Gap(30),
                          if (state.loading)
                            Expanded(
                              child: Align(
                                alignment: Alignment.center,
                                child: CircularProgressIndicator(),
                              ),
                            )
                          else ...[
                            if (fio.isNotEmpty) UserNameSection(fio: fio),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 250),
                              layoutBuilder: (currentChild, previousChildren) {
                                return Stack(
                                  alignment: Alignment.topCenter,
                                  children: [
                                    ...previousChildren,
                                    if (currentChild != null) currentChild,
                                  ],
                                );
                              },
                              child: order.orderNumber.isNotEmpty
                                  ? KeyedSubtree(
                                      key: const ValueKey('active'),
                                      child: ActiveLoanContainer(
                                        order: order,
                                      ).padding(top: 30),
                                    )
                                  : KeyedSubtree(
                                      key: const ValueKey('calc'),
                                      child: const CalculatorContainer()
                                          .padding(top: 15),
                                    ),
                            ),
                            Gap(15),
                            ToRightButton(
                              label: 'График платежей',
                              onPress: () =>
                                  context.push(AppRoutes.paymentSchedule),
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
                              onPress: () =>
                                  context.push(AppRoutes.myData, extra: user),
                            ),
                            if (order.orderNumber.isNotEmpty) ...[
                              Gap(10),
                              ToRightButton(
                                label: 'Условия займа',
                                onPress: () =>
                                    context.push(AppRoutes.loanTerms),
                              ),
                            ],
                            // Gap(10),
                            // ToRightButton(
                            //   label: 'О нас',
                            //   onPress: () => context.push(AppRoutes.aboutUs),
                            // ),
                            Gap(10),
                            ToRightButton(
                              label: 'Документы',
                              onPress: () => context.push(AppRoutes.documents),
                            ),
                            Gap(40),
                            AppButton(
                              onPress: () => context.read<HomeCubit>().logOut(),
                              isLoading: state.logoutLoading,
                              text: 'Выйти из профиля',
                            ),
                            Gap(40),
                            FeedbackBanner(email: email, phone: phone),
                            Gap(40),
                          ],
                          AppPolicyAndVersion(),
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
