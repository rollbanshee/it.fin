import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:it_fin_cloaca/features/presentation/pages/settings/widgets/get_notifs_checkbox.dart';

import '../../widgets/top_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TopBar(canBack: true),
              Gap(30),
              Text('Найстройки', style: AppTextStyles.f24w600),
              Gap(30),
              GetNotifsCheckbox(onPress: () {}),
              Spacer(),
              Gap(40),
              AppPolicyAndVersion(),
            ],
          ),
        ),
      ),
    );
  }
}
