import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_button.dart';
import '../../../../../core/customs/app_container.dart';
import '../../../../../core/customs/app_slider.dart';
import '../widgets/from_amount_to_days_banner.dart';
import '../widgets/refund_deadline_row.dart';

class CalculatorContainer extends StatelessWidget {
  const CalculatorContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(10),
        FromAmountToDaysBanner(),
        Gap(10),
        AppContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSlider(
                value: 14214,
                max: 100000,
                min: 1000,
                step: 1000,
                label: 'Выберите сумму',
                onChanged: (v) {},
              ),
              Gap(15),
              AppSlider(
                value: 10,
                max: 100,
                min: 7,
                step: 1,
                label: 'Выберите срок',
                badge: 'дней',
                onChanged: (v) {},
              ),
              Gap(15),
              RefundDeadlineRow(deadline: '19.06.26', amount: 27000),
              Gap(15),
              AppButton(onPress: () {}, text: 'Получить деньги'),
            ],
          ),
        ),
      ],
    );
  }
}
