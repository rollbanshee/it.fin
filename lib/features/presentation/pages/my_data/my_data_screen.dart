import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/data/models/card/card_model.dart';
import 'package:it_fin_cloaca/features/presentation/logic/my_data/my_data_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/widgets/to_right_button.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../logic/home/home/home_cubit.dart';
import '../../widgets/top_bar.dart';
import '../../widgets/user_name_section.dart';
import 'widgets/birth_date_row.dart';

class MyDataScreen extends StatelessWidget {
  const MyDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.read<HomeCubit>();
    final myDataCubit = context.read<MyDataCubit>();
    final user = myDataCubit.state.user;
    final name = user.fio;
    final birthDate = user.birthDate;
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
                    BlocSelector<MyDataCubit, MyDataState, List<CardModel>>(
                      selector: (state) => state.user.cards,
                      builder: (context, cards) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (cards.isEmpty)
                              Text(
                                'Нет доступных карт',
                                textAlign: TextAlign.center,
                                style: AppTextStyles.f16w500,
                              ).padding(vertical: 50)
                            else ...[
                              Gap(20),
                              ...cards.expand(
                                (card) => [
                                  ToRightButton(
                                    buttonDisabled: true,
                                    iconColor: Colors.transparent,
                                    wid: SvgPicture.asset(
                                      AppConstants.getCardIcon(card.number),
                                    ),
                                    label: AppConstants.getCardcShortNumber(
                                      card.number,
                                    ),
                                  ),
                                  Gap(10),
                                ],
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                    AppButton(
                      height: 70,
                      radius: 18,
                      text: 'Добавить карту',
                      borderColor: AppColors.border,
                      type: ButtonType.white,
                      onPress: () => context.push(AppRoutes.addCard),
                    ),
                    Spacer(),
                    Gap(40),
                    BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, state) {
                        return Column(
                          children: [
                            AppButton(
                              onPress: () => homeCubit.logOut(),
                              isLoading: state.logoutLoading,
                              text: 'Выйти из профиля',
                            ),
                            Gap(10),
                            AppButton(
                              onPress: () => homeCubit.deleteProfile(),
                              isLoading: homeCubit.state.deleteProfileLoading,
                              text: 'Удалить аккаунт',
                              type: ButtonType.black,
                            ),
                          ],
                        );
                      },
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
