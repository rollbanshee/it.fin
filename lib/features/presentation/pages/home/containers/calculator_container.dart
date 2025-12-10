import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/calculator/calculator_cubit.dart';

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
      child: Column(
        children: [
          Gap(10),
          FromAmountToDaysBanner(),
          Gap(10),
          BlocBuilder<CalculatorCubit, CalculatorState>(
            builder: (context, state) {
              final calcCubit = context.read<CalculatorCubit>();
              return AppContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppSlider(
                      value: state.amount,
                      max: 100000,
                      min: 1000,
                      step: 1000,
                      label: 'Выберите сумму',
                      onChanged: calcCubit.onAmountChanged,
                    ),
                    Gap(15),
                    AppSlider(
                      value: state.term,
                      max: 100,
                      min: 7,
                      step: 1,
                      label: 'Выберите срок',
                      badge: 'дней',
                      onChanged: calcCubit.onTermChanged,
                    ),
                    Gap(15),
                    RefundDeadlineRow(
                      deadline: state.deadline,
                      amount: state.refundAmount,
                    ),
                    Gap(15),
                    AppButton(onPress: () {}, text: 'Получить деньги'),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
