import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/features/data/models/app_info/app_info_model.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';

import '../../../../../core/customs/app_container.dart';
import '../../../../../core/theme/app_textstyles.dart';
import '../../../widgets/black_small_texts_row.dart';
import '../../../widgets/paragraph_richtext.dart';

class RequiredTermsSection extends StatelessWidget {
  final OrderModel order;
  final AppInfoModel appInfo;
  const RequiredTermsSection({
    super.key,
    required this.order,
    required this.appInfo,
  });

  @override
  Widget build(BuildContext context) {
    final calc = appInfo.calculator;
    final contacts = appInfo.contacts;
    return AppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Обязательные условия', style: AppTextStyles.f16w700),
          Gap(20),
          BlackSmallTextsRow(
            title1: 'Минимальный возраст заемщика:',
            title2: '${contacts.minAge} лет',
          ),
          Gap(5),
          BlackSmallTextsRow(
            title1: 'Процентная ставка (APR):',
            title2: '${calc.psk}% годовых',
          ),
          Gap(5),
          BlackSmallTextsRow(
            title1: 'Общая сумма к возврату:',
            title2: '${order.refundAmount} ₽',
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
            title2: '${calc.minSum} ₽ - ${calc.maxSum} ₽',
          ),
          Gap(10),
          BlackSmallTextsRow(
            title1: 'Минимальный/максимальный срок:',
            title2: '${calc.minPeriod}-${calc.maxPeriod} дней',
          ),
          Gap(20),
          ParagraphRichText(
            title1: 'Займ предоставляет:',
            title2:
                '${contacts.companyName}\n(ИНН ${contacts.inn}, ОГРН ${contacts.ogrn})',
          ),
          Gap(20),
          ParagraphRichText(
            title1: 'Контакты:',
            title2: '${contacts.email}\n+${contacts.phoneNumber}',
          ),
        ],
      ),
    );
  }
}
