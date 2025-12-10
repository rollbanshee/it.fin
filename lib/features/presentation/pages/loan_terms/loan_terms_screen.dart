import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';

import '../../widgets/top_bar.dart';
import 'widgets/agreement_checkbox.dart';
import 'widgets/loan_parameters_section.dart';
import 'widgets/required_terms_section.dart';

class LoanTermsScreen extends StatelessWidget {
  const LoanTermsScreen({super.key});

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
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TopBar(label: 'Условия займа', canBack: true),
                Gap(30),
                LoanParametersSection(),
                Gap(10),
                RequiredTermsSection(),
                Gap(20),
                AgreementCheckbox(onPress: () {}),
                Gap(40),
                AppButton(text: 'Отправить заявку', onPress: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
