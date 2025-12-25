import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../theme/app_textstyles.dart';
import 'app_button.dart';

class AppErrorRow extends StatelessWidget {
  final String error;
  final VoidCallback? onPress;
  final bool isLoading;
  const AppErrorRow({
    super.key,
    required this.error,
    this.onPress,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 48),
            const Gap(16),
            Flexible(
              child: Text(
                error,
                textAlign: TextAlign.center,
                style: AppTextStyles.f16w500,
              ),
            ),
          ],
        ),
        if (onPress != null) ...[
          Gap(20),
          AppButton(
            width: MediaQuery.of(context).size.width * 0.3,
            height: 40,
            text: 'Обновить',
            isLoading: isLoading,
            onPress: onPress!,
          ),
        ],
      ],
    );
  }
}
