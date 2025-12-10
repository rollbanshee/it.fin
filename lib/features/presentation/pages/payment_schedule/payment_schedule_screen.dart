import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/customs/app_policy_and_version.dart';
import '../../../../core/theme/app_textstyles.dart';
import '../../widgets/to_right_button.dart';
import '../../widgets/top_bar.dart';

class PaymentScheduleScreen extends StatelessWidget {
  const PaymentScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final docs = [
      ['19.07.2026', '2000 ₽', false],
      ['19.08.2026', '2000 ₽', true],
      ['10.04.2026', '2000 ₽', true],
      ['09.05.2026', '2000 ₽', true],
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TopBar(canBack: true),
                    Gap(30),
                    Text('График платежей', style: AppTextStyles.f24w600),
                    Gap(30),
                    ...docs.expand(
                      (i) => [
                        ToRightButton(
                          label: i[0] as String,
                          rightLabel: i[1] as String,
                          isActive: i[2] as bool,
                          buttonDisabled: true,
                          onPress: () {},
                        ),
                        Gap(10),
                      ],
                    ),
                    Spacer(),
                    Gap(40),
                    AppPolicyAndVersion(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
