import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/features/presentation/widgets/to_right_button.dart';

import '../../../../core/customs/app_policy_and_version.dart';
import '../../../../core/theme/app_textstyles.dart';
import '../../widgets/top_bar.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final docs = [
      'Документы 1',
      'Документы 2',
      'Документы 3',
      'Документы 4',
      'Документы 5',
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
                    Text('Документы', style: AppTextStyles.f24w600),
                    Gap(30),
                    ...docs.expand(
                      (i) => [ToRightButton(label: i, onPress: () {}), Gap(10)],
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
