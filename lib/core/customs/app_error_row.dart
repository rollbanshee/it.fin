import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../theme/app_textstyles.dart';

class AppErrorRow extends StatelessWidget {
  final String error;
  const AppErrorRow({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.error_outline, color: Colors.red, size: 48),
        const Gap(16),
        Expanded(
          child: Text(
            error,
            textAlign: TextAlign.center,
            style: AppTextStyles.f14w500,
          ),
        ),
      ],
    );
  }
}
