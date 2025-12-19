import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/presentation/widgets/to_right_button.dart';

import '../../logic/home/home/home_cubit.dart';
import '../../widgets/top_bar.dart';
import '../../widgets/user_name_section.dart';
import 'widgets/birth_date_row.dart';

class MyDataScreen extends StatelessWidget {
  const MyDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.read<HomeCubit>();
    final user = homeCubit.state.user;
    final name = user?.fio ?? '';
    final birthDate = user?.birthDate ?? '';
    final cards = user?.cards ?? [];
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
                    UserNameSection(fio: name),
                    Gap(20),
                    BirthDateRow(birthDate: birthDate),
                    Gap(30),
                    Text('Мои карты', style: AppTextStyles.f24w600),
                    Gap(20),
                    ...cards.expand(
                      (card) => [
                        ToRightButton(
                          wid: SvgPicture.asset(
                            AppConstants.getCardIcon(card.number),
                          ),
                          label: AppConstants.getCardcShortNumber(card.number),
                          onPress: () {},
                        ),
                        Gap(10),
                      ],
                    ),
                    AppButton(
                      height: 70,
                      radius: 18,
                      text: 'Добавить карту',
                      borderColor: AppColors.border,
                      type: ButtonType.white,
                      onPress: () {},
                    ),
                    // Spacer(),
                    const Gap(30),
                    Spacer(),
                    AppButton(
                      onPress: () => homeCubit.logOut(),
                      text: 'Выйти из профиля',
                    ),
                    Gap(10),
                    AppButton(
                      onPress: () => homeCubit.logOut(),
                      text: 'Удалить аккаунт',
                      type: ButtonType.black,
                    ),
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
