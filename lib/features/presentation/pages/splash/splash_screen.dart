import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/theme/app_colors.dart';
import 'package:it_fin_cloaca/features/presentation/logic/splash/splash_cubit.dart';

import '../../../../core/customs/app_error_row.dart';
import '../../../../core/di/get_it.dart';
import '../../../../core/router/redirect_service.dart';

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
              listener: (context, state) {
                final route = getIt.get<RedirectService>().initRouteCheck();
                context.go(route);
              },
              builder: (context, state) => state.maybeWhen(
                loading: () =>
                    CircularProgressIndicator(color: AppColors.mainPurple),
                error: (error) => SingleChildScrollView(
                  child: AppErrorRow(
                    error: error.message,
                    onPress: () => context.read<SplashCubit>().loadAppInfo(),
                  ),
                ),
                orElse: () => SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
