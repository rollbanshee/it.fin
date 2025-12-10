import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../widgets/active_loan_purple_section.dart';
import '../../../widgets/black_texts_row.dart';

class ActiveLoanContainer extends StatelessWidget {
  const ActiveLoanContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      innerPadding: EdgeInsets.zero,
      child: Column(
        children: [
          ActiveLoanPurpleSection(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              children: [
                BlackTextsRow(title1: 'Проценты', title2: '0 ₽'),
                Gap(15),
                BlackTextsRow(title1: 'Номер договора', title2: '0726-4317339'),
                Gap(15),
                BlackTextsRow(title1: 'Дата выдачи', title2: '19.06.2026'),
                Gap(15),
                BlackTextsRow(title1: 'Дата возврата', title2: '19.08.2026'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
