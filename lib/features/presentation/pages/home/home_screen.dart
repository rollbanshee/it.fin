import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';

import 'containers/calculator_container.dart';
import 'widgets/feedback_banner.dart';
import 'widgets/to_right_button.dart';
import 'widgets/top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Gap(25),
                TopBar(),
                CalculatorContainer(),
                Gap(15),
                ToRightButton(
                  label: 'График платежей',
                  onPress: () {},
                  icon: Icons.calendar_month_outlined,
                  size: 32,
                  iconColor: AppColors.border,
                ),
                Gap(10),
                ToRightButton(label: 'Условия займа', onPress: () {}),
                Gap(10),
                ToRightButton(label: 'О нас', onPress: () {}),
                Gap(10),
                ToRightButton(label: 'Документы', onPress: () {}),
                Gap(30),
                FeedbackBanner(),
                Gap(25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
