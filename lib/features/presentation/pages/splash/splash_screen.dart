import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_fin_cloaca/core/router/go_router.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/features/presentation/logic/splash/splash_cubit.dart';

import '../../../../core/customs/app_error_row.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Center(
            child: BlocConsumer<SplashCubit, SplashState>(
              listenWhen: (previous, current) => current is Ready,
              listener: (context, state) => router.refresh(),
              builder: (context, state) => state.maybeWhen(
                loading: () =>
                    CircularProgressIndicator(color: AppColors.mainPurple),
                error: (error) => AppErrorRow(error: error.message),
                orElse: () => SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
