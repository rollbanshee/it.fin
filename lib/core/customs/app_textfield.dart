import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:styled_widget/styled_widget.dart';

import '../theme/app_colors.dart';
import '../theme/app_textstyles.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final List<TextInputFormatter>? formatters;
  final String? hintText;
  final TextInputType keyboardType;
  const AppTextField({
    super.key,
    required this.controller,
    this.label = '',
    this.formatters,
    this.hintText,
    this.keyboardType = TextInputType.number,
  });

  @override
  Widget build(BuildContext context) {
    final outlineInputBorder = OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.border),
      borderRadius: BorderRadius.circular(18),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: AppTextStyles.f14w400.copyWith(color: AppColors.lightText),
          ).padding(horizontal: 10),
          Gap(10),
        ],
        TextField(
          keyboardType: keyboardType,
          inputFormatters: formatters,
          style: AppTextStyles.f16w500,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            hintStyle: AppTextStyles.f16w400.copyWith(
              color: AppColors.lightText,
            ),
            hintText: hintText,
            border: outlineInputBorder,
            enabledBorder: outlineInputBorder,
            focusedBorder: outlineInputBorder,
            disabledBorder: outlineInputBorder,
          ),
        ),
      ],
    );
  }
}
