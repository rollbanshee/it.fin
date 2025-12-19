import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';

import '../../../../../core/customs/app_container.dart';
import '../widgets/active_loan_purple_section.dart';
import '../../../widgets/black_texts_row.dart';

class ActiveLoanContainer extends StatelessWidget {
  final OrderModel order;
  const ActiveLoanContainer({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final loanNumber = order.orderNumber;
    final mainDebt = order.amount;
    final percents = order.percents;
    final startDate = order.startDate;
    final endDate = order.endDate;
    return AppContainer(
      innerPadding: EdgeInsets.zero,
      child: Column(
        children: [
          ActiveLoanPurpleSection(loanNumber: loanNumber, mainDebt: mainDebt),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              children: [
                BlackTextsRow(title1: 'Проценты', title2: '$percents ₽'),
                Gap(15),
                BlackTextsRow(title1: 'Номер договора', title2: loanNumber),
                Gap(15),
                BlackTextsRow(title1: 'Дата выдачи', title2: startDate),
                Gap(15),
                BlackTextsRow(title1: 'Дата возврата', title2: endDate),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
