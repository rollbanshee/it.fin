import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/theme/app_textstyles.dart';
import '../../../widgets/black_small_texts_row.dart';
import '../../../widgets/paragraph_richtext.dart';

class RequiredTermsSection extends StatelessWidget {
  const RequiredTermsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Обязательные условия', style: AppTextStyles.f16w700),
          Gap(20),
          BlackSmallTextsRow(
            title1: 'Минимальный возраст заемщика:',
            title2: '18 лет',
          ),
          Gap(5),
          BlackSmallTextsRow(
            title1: 'Процентная ставка (APR):',
            title2: '24% годовых',
          ),
          Gap(5),
          BlackSmallTextsRow(
            title1: 'Общая сумма к возврату:',
            title2: '64 800 ₽',
          ),
          Gap(20),
          ParagraphRichText(
            title1: 'Комиссии и штрафы:',
            title2:
                'При несвоевременной оплате начисляется пеня в размере 0,1% от суммы просроченного платежа за каждый день просрочки.\nДругие комиссии и скрытые платежи отсутствуют.',
          ),
          Gap(20),
          BlackSmallTextsRow(
            title1: 'Минимальная/максимальная\nсумма займа:',
            title2: '1000 ₽ - 100 000',
          ),
          Gap(10),
          BlackSmallTextsRow(
            title1: 'Минимальный/максимальный срок:',
            title2: '7-365 дней',
          ),
          Gap(20),
          ParagraphRichText(
            title1: 'Займ предоставляет:',
            title2:
                'ООО "Имя Компании "АБВ"\n(ИНН 123456789123, ОГРН 1234567890123)',
          ),
          Gap(20),
          ParagraphRichText(
            title1: 'Контакты:',
            title2: 'support@test.ru\n+7 (000) 000-00-00',
          ),
        ],
      ),
    );
  }
}
