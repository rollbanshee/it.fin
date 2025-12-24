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
  final String? errorText;
  final Function(String v)? onChanged;
  final double vpadding;
  final double hpadding;
  final bool obscureText;
  const AppTextField({
    super.key,
    required this.controller,
    this.label = '',
    this.formatters,
    this.hintText,
    this.keyboardType = TextInputType.number,
    this.errorText,
    this.onChanged,
    this.vpadding = 14,
    this.hpadding = 12,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    final error = errorText != null && errorText!.isEmpty ? null : errorText;
    final isError = error != null && error.isNotEmpty;
    final outlineInputBorder = OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.border),
      borderRadius: BorderRadius.circular(18),
    );
    final errorBorder = outlineInputBorder.copyWith(
      borderSide: BorderSide(color: Colors.red),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: AppTextStyles.f14w400.copyWith(
              color: isError ? Colors.red : AppColors.lightText,
            ),
          ).padding(horizontal: 10),
          Gap(10),
        ],
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: formatters,
          style: AppTextStyles.f16w500,
          obscureText: obscureText,
          onChanged: onChanged,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              vertical: vpadding,
              horizontal: hpadding,
            ),
            hintStyle: AppTextStyles.f16w400.copyWith(
              color: isError ? Colors.red : AppColors.lightText,
            ),
            errorText: error,
            hintText: hintText,
            border: outlineInputBorder,
            enabledBorder: outlineInputBorder,
            focusedBorder: outlineInputBorder,
            disabledBorder: outlineInputBorder,
            errorStyle: AppTextStyles.f14w400.copyWith(color: Colors.red),
            errorBorder: errorBorder,
            focusedErrorBorder: errorBorder,
          ),
        ),
      ],
    );
  }
}
