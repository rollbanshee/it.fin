// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/di/get_it.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/auth_local_data_source.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/onboarding_local_data_source.dart';
import 'package:it_fin_cloaca/features/presentation/logic/auth/auth_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/onboarding/onboarding_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/timer/timer_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/pages/auth/auth_screen.dart';
import 'package:it_fin_cloaca/features/presentation/pages/my_data/my_data_screen.dart';
import 'package:it_fin_cloaca/features/presentation/pages/onboarding/onboarding_screen.dart';

import '../../features/presentation/pages/about_us/about_us_screen.dart';
import '../../features/presentation/pages/documents/documents_screen.dart';
import '../../features/presentation/pages/home/home_screen.dart';
import '../../features/presentation/pages/loan_terms/loan_terms_screen.dart';
import '../../features/presentation/pages/payment_schedule/payment_schedule_screen.dart';
import '../../features/presentation/pages/settings/settings_screen.dart';
import '../theme/app_transitions.dart';

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.home,
  redirect: (context, state) {
    final onBoardingLocal = getIt.get<OnboardingLocalDataSource>();
    final authLocal = getIt.get<AuthLocalDataSource>();
    final onboardingShown = onBoardingLocal.isShown;
    final user = authLocal.getUser();
    if (!onboardingShown) return AppRoutes.onboarding;
    if (user == null) return AppRoutes.auth;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt.get<OnboardingCubit>(),
        child: const OnboardingScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.auth,
      pageBuilder: (context, state) => AppTransitions.cupertinoPage(
        MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt.get<AuthCubit>()),
            BlocProvider(create: (context) => getIt.get<TimerCubit>()),
          ],
          child: AuthScreen(),
        ),
        state,
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: (context, state) => AppTransitions.fade(HomeScreen(), state),
      routes: [
        GoRoute(
          path: AppRoutes.paymentSchedule,
          pageBuilder: (context, state) =>
              AppTransitions.cupertinoPage(PaymentScheduleScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.settings,
          pageBuilder: (context, state) =>
              AppTransitions.cupertinoPage(SettingsScreen(), state),
        ),
         GoRoute(
          path: AppRoutes.myData,
          pageBuilder: (context, state) =>
              AppTransitions.cupertinoPage(MyDataScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.loanTerms,
          pageBuilder: (context, state) =>
              AppTransitions.cupertinoPage(LoanTermsScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.aboutUs,
          pageBuilder: (context, state) =>
              AppTransitions.cupertinoPage(AboutUsScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.documents,
          pageBuilder: (context, state) =>
              AppTransitions.cupertinoPage(DocumentsScreen(), state),
        ),
      ],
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
