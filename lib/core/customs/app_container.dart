import 'package:flutter/material.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';

class AppContainer extends StatelessWidget {
  final EdgeInsets innerPadding;
  final double radius;
  final Color bgColor;
  final Color borderColor;
  final double? width;
  final double? height;
  final Widget? child;
  const AppContainer({
    super.key,
    this.innerPadding = const EdgeInsets.all(25),
    this.radius = 25,
    this.bgColor = Colors.white,
    this.borderColor = AppColors.border,
    this.width,
    this.height,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: innerPadding,
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(blurRadius: 15, spreadRadius: 0, color: AppColors.shadow15),
        ],
      ),
      child: child,
    );
  }
}
