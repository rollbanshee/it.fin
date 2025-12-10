import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/theme/app_textstyles.dart';
import '../../../widgets/black_texts_row.dart';

class LoanParametersSection extends StatelessWidget {
  const LoanParametersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Параметры займа', style: AppTextStyles.f16w700),
          Gap(20),
          BlackTextsRow(title1: 'Телефон', title2: '+79999999999'),
          Gap(15),
          BlackTextsRow(title1: 'Сумма займа', title2: '0 ₽'),
          Gap(15),
          BlackTextsRow(title1: 'Проценты', title2: '0 ₽'),
          Gap(15),
          BlackTextsRow(title1: 'Номер договора', title2: '0726-4317339'),
          Gap(15),
          BlackTextsRow(title1: 'Дата выдачи', title2: '19.06.2026'),
          Gap(15),
          BlackTextsRow(title1: 'Дата возврата', title2: '19.08.2026'),
        ],
      ),
    );
  }
}
