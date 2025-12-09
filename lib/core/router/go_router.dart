// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:it_fin_cloaca/features/presentation/logic/auth/auth_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/onboarding/onboarding_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/timer/timer_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/pages/auth/auth_screen.dart';
import 'package:it_fin_cloaca/features/presentation/pages/onboarding/onboarding_screen.dart';

import '../../features/presentation/pages/home/home_screen.dart';
import '../data/local/app_local.dart';
import '../theme/app_transitions.dart';

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.home,
  redirect: (context, state) {
    final token = AppLocal.instance.getToken();
    final onboardingShown = AppLocal.instance.getOnboardingShown();
    if (!onboardingShown) return AppRoutes.onboarding;
    if (token.isEmpty) return AppRoutes.auth;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => BlocProvider(
        create: (_) => OnboardingCubit(),
        child: const OnboardingScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.auth,
      pageBuilder: (context, state) => AppTransitions.cupertinoPage(
        MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => AuthCubit()),
            BlocProvider(create: (context) => TimerCubit()),
          ],
          child: AuthScreen(),
        ),
        state,
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: (context, state) => AppTransitions.fade(HomeScreen(), state),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: Center(
        child: Text(
          'Ошибка навигации',
          style: AppTextStyles.f20w500.copyWith(color: Colors.black),
        ),
      ),
    ),
  ),
);
