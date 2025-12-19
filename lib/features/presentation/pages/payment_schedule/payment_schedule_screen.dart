import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/features/presentation/logic/payments_schedule/payments_schedule_cubit.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../../../core/customs/app_error_row.dart';
import '../../../../core/customs/app_policy_and_version.dart';
import '../../../../core/theme/app_textstyles.dart';
import '../../widgets/to_right_button.dart';
import '../../widgets/top_bar.dart';

class PaymentScheduleScreen extends StatelessWidget {
  const PaymentScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentsScheduleCubit = context.read<PaymentsScheduleCubit>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator.adaptive(
          onRefresh: () => paymentsScheduleCubit.getPaymentSchedules(),
          child: CustomScrollView(
            physics: AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TopBar(canBack: true),
                      Gap(30),
                      Text('График платежей', style: AppTextStyles.f24w600),
                      Gap(30),
                      Expanded(
                        child:
                            BlocBuilder<
                              PaymentsScheduleCubit,
                              PaymentsScheduleState
                            >(
                              builder: (context, state) {
                                return state.maybeWhen(
                                  loaded: (payments) => Column(
                                    children: payments.isEmpty
                                        ? [
                                            Align(
                                              alignment: Alignment.center,
                                              child: Text(
                                                'График платежей пуст',
                                                textAlign: TextAlign.center,
                                                style: AppTextStyles.f14w500,
                                              ),
                                            ),
                                          ]
                                        : payments
                                              .map(
                                                (payment) => ToRightButton(
                                                  label: payment.title,
                                                  rightLabel: payment.amount,
                                                  buttonDisabled: true,
                                                ).padding(bottom: 10),
                                              )
                                              .toList(),
                                  ),
                                  loading: () => Align(
                                    alignment: Alignment.center,
                                    child: CircularProgressIndicator(),
                                  ),
                                  error: (e) => Align(
                                    alignment: Alignment.center,
                                    child: AppErrorRow(error: e),
                                  ),
                                  orElse: () => SizedBox(),
                                );
                              },
                            ),
                      ),
                      Gap(40),
                      AppPolicyAndVersion(),
                    ],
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
