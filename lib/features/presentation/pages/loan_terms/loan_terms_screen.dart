import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/features/presentation/logic/loan_terms/loan_terms_cubit.dart';

import '../../logic/home/home/home_cubit.dart';
import '../../widgets/top_bar.dart';
import 'widgets/agreement_checkbox.dart';
import 'widgets/loan_parameters_section.dart';
import 'widgets/required_terms_section.dart';

class LoanTermsScreen extends StatelessWidget {
  const LoanTermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.read<HomeCubit>();
    final loanTermsCubit = context.read<LoanTermsCubit>();
    final appInfo = loanTermsCubit.appInfo;
    final user = homeCubit.state.user;
    final order = user.order;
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
                LoanParametersSection(phone: user.phone, order: order),
                Gap(10),
                RequiredTermsSection(order: order, appInfo: appInfo),
                Gap(20),
                BlocConsumer<LoanTermsCubit, LoanTermsState>(
                  listenWhen: (p, c) => !p.accepted && c.accepted,
                  listener: (context, state) => homeCubit.refreshUser(),
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AgreementCheckbox(
                          value: state.checkbox,
                          disabled: state.accepted,
                          onPress: () => loanTermsCubit.toggleCheckbox(),
                        ),
                        Gap(40),
                        AppButton(
                          text: 'Отправить заявку',
                          onPress: () => loanTermsCubit.saveLoanTermsAccepted(),
                          disabled: state.accepted,
                          isLoading: state.isLoading,
                        ),
                        Gap(15),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
