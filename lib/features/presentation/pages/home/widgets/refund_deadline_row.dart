import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_textstyles.dart';

class RefundDeadlineRow extends StatelessWidget {
  final String deadline;
  final int amount;
  const RefundDeadlineRow({
    super.key,
    this.deadline = '00.00.00',
    this.amount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Column(
            children: [
              Text('Срок до:', style: AppTextStyles.f12w500),
              Text(deadline, style: AppTextStyles.f18w600),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.lightPurple,
            ),
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                Text('Итого к возврату:', style: AppTextStyles.f12w500),
                Text('$amount ₽', style: AppTextStyles.f18w600),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
