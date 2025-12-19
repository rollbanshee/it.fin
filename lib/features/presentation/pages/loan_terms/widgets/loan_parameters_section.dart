import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/theme/app_textstyles.dart';
import '../../../widgets/black_texts_row.dart';

class LoanParametersSection extends StatelessWidget {
  final String phone;
  final OrderModel order;
  const LoanParametersSection({
    super.key,
    required this.order,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Параметры займа', style: AppTextStyles.f16w700),
          Gap(20),
          BlackTextsRow(title1: 'Телефон', title2: '+$phone'),
          Gap(15),
          BlackTextsRow(title1: 'Сумма займа', title2: '${order.amount} ₽'),
          Gap(15),
          BlackTextsRow(title1: 'Проценты', title2: '${order.percents} ₽'),
          Gap(15),
          BlackTextsRow(title1: 'Номер договора', title2: order.orderNumber),
          Gap(15),
          BlackTextsRow(title1: 'Дата выдачи', title2: order.startDate),
          Gap(15),
          BlackTextsRow(title1: 'Дата возврата', title2: order.endDate),
        ],
      ),
    );
  }
}
