// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:it_fin_cloaca/core/customs/bouncing_button.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';

enum ButtonType { white, purple, black }

class AppButton extends StatelessWidget {
  final VoidCallback onPress;
  final bool disabled;
  final Widget? wid;
  final String text;
  final double radius;
  final double height;
  final bool isLoading;
  final HitTestBehavior? behavior;
  final double fontSize;
  final FontWeight fontWeight;
  final ButtonType type;
  final Color? color;
  final Color? textColor;
  final Color? disabledColor;
  final Color? disabledTextColor;
  final Color? loadingColor;
  final BoxBorder? border;
  final Color borderColor;
  final double? width;
  const AppButton({
    super.key,
    required this.onPress,
    this.wid,
    this.text = '',
    this.radius = 20,
    this.height = 60,
    this.disabled = false,
    this.isLoading = false,
    this.behavior = HitTestBehavior.opaque,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    this.type = ButtonType.purple,
    this.color,
    this.disabledColor,
    this.loadingColor,
    this.textColor,
    this.disabledTextColor,
    this.border,
    this.borderColor = Colors.transparent,
    this.width,
  });

  Color get _color =>
      color ??
      (type == ButtonType.purple
          ? AppColors.mainPurple
          : type == ButtonType.black
          ? Colors.black
          : Colors.white);
  Color get _disabledColor =>
      disabledColor ??
      (type == ButtonType.purple
          ? AppColors.lightPurple
          : type == ButtonType.black
          ? Colors.black26
          : AppColors.border);
  Color get _loadingColor =>
      loadingColor ??
      (type == ButtonType.purple || type == ButtonType.black
          ? Colors.white
          : AppColors.mainPurple);
  Color get _textColor =>
      textColor ??
      (type == ButtonType.purple || type == ButtonType.black
          ? Colors.white
          : AppColors.mainPurple);
  Color get _disabledTextColor =>
      disabledTextColor ??
      (type == ButtonType.purple
          ? AppColors.lightPurpleText
          : type == ButtonType.black
          ? Colors.black38
          : AppColors.lightText);
  @override
  Widget build(BuildContext context) {
    return BouncingButton(
      onPress: onPress,
      behavior: behavior,
      isDisabled: disabled || isLoading,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: disabled ? _disabledColor : _color,
          borderRadius: BorderRadius.circular(radius),
          border: borderColor == Colors.transparent
              ? null
              : border ?? Border.all(color: borderColor),
        ),
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: _loadingColor,
                  strokeWidth: 2.5,
                ),
              )
            : wid ??
                  Text(
                    text,
                    style: TextStyle(
                      color: disabled ? _disabledTextColor : _textColor,
                      fontSize: fontSize,
                      fontWeight: fontWeight,
                    ),
                  ),
      ),
    );
  }
}
