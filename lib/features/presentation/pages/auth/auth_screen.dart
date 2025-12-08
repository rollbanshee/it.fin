import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/customs/app_button.dart';
import 'package:it_fin_cloaca/core/customs/app_policy_and_version.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:it_fin_cloaca/features/presentation/pages/auth/widgets/auth_step_info.dart';
import 'package:it_fin_cloaca/features/presentation/pages/auth/widgets/auth_step_sms.dart';
import 'package:styled_widget/styled_widget.dart';

import 'widgets/auth_step_phone.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [AuthStepPhone(), AuthStepSms(), AuthStepInfo()];
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: SafeArea(
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            CupertinoIcons.left_chevron,
                            color: AppColors.mainPurple,
                          ),
                        ),
                      ).padding(horizontal: 10),
                      Gap(35),
                      Text(
                        'IT-финансы',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.f36w700.copyWith(
                          color: AppColors.mainPurple,
                        ),
                      ),
                      Gap(70),
                      Expanded(
                        child: ExpandablePageView.builder(
                          // physics: NeverScrollableScrollPhysics(),
                          itemCount: pages.length,
                          itemBuilder: (context, index) {
                            return pages[index].padding(horizontal: 25);
                          },
                        ),
                      ),
                      Gap(35),
                      AppButton(
                        text: 'Отправить код повторно',
                        onPress: () {},
                        color: AppColors.lightGray,
                        textColor: Colors.black,
                      ).padding(horizontal: 25),
                      Gap(15),
                      AppButton(
                        text: 'Войти / Зарегистрироваться',
                        onPress: () {},
                      ).padding(horizontal: 25),
                      Gap(35),
                      AppPolicyAndVersion().padding(horizontal: 25),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
