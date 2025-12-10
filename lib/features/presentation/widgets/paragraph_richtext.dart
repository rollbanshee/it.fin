import 'package:flutter/material.dart';

import '../../../core/theme/app_textstyles.dart';

class ParagraphRichText extends StatelessWidget {
  final String title1;
  final String title2;
  const ParagraphRichText({
    super.key,
    required this.title1,
    required this.title2,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: AppTextStyles.f12w500.copyWith(height: 1, color: Colors.black),
        children: [
          TextSpan(text: '$title1\n', style: AppTextStyles.f11w700),
          TextSpan(text: title2),
        ],
      ),
    );
  }
}
