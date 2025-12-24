import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/calculator/calculator_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/home/home_cubit.dart';

import '../../../../../core/customs/app_button.dart';
import '../../../../../core/customs/app_container.dart';
import '../../../../../core/customs/app_slider.dart';
import '../../../../../core/di/get_it.dart';
import '../widgets/from_amount_to_days_banner.dart';
import '../widgets/refund_deadline_row.dart';

class CalculatorContainer extends StatelessWidget {
  const CalculatorContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<CalculatorCubit>(),
      child: BlocConsumer<CalculatorCubit, CalculatorState>(
        listenWhen: (previous, current) =>
            previous.isLoading &&
            !current.isLoading &&
            current.error.isEmpty &&
            current.user != null,
        listener: (context, state) =>
            context.read<HomeCubit>().refreshUser(user: state.user),
        builder: (context, state) {
          final calcCubit = context.read<CalculatorCubit>();
          final amount = state.amount;
          final maxAmount = state.calc.maxSum.toDouble();
          final minAmount = state.calc.minSum.toDouble();
          final stepAmount = 1000;
          final term = state.term;
          final maxTerm = state.calc.maxPeriod.toDouble();
          final minTerm = state.calc.minPeriod.toDouble();
          final stepTerm = 1;
          final deadline = AppConstants.calcDeadlineFormat(state.deadline);
          final refundAmount = state.refundAmount;
          return Column(
            children: [
              Gap(10),
              FromAmountToDaysBanner(
                minAmount: minAmount.toInt().toString(),
                minTerm: maxTerm.toInt().toString(),
              ),
              Gap(10),
              AppContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppSlider(
                      value: amount,
                      max: maxAmount,
                      min: minAmount,
                      step: stepAmount,
                      label: 'Выберите сумму',
                      onChanged: calcCubit.onAmountChanged,
                    ),
                    Gap(15),
                    AppSlider(
                      value: term,
                      max: maxTerm,
                      min: minTerm,
                      step: stepTerm,
                      label: 'Выберите срок',
                      badge: 'дней',
                      onChanged: calcCubit.onTermChanged,
                    ),
                    Gap(15),
                    RefundDeadlineRow(deadline: deadline, amount: refundAmount),
                    Gap(15),
                    AppButton(
                      onPress: () => calcCubit.getMoney(),
                      isLoading: state.isLoading,
                      text: 'Получить деньги',
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
