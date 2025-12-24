// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/di/get_it.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_textstyles.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';
import 'package:it_fin_cloaca/features/presentation/logic/documents/documents_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/loan_terms/loan_terms_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/my_data/my_data_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/payments_schedule/payments_schedule_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/settings/settings_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/splash/splash_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/auth_steps/auth_steps_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/home/home_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/onboarding/onboarding_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/timer/timer_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/pages/auth/auth_screen.dart';
import 'package:it_fin_cloaca/features/presentation/pages/my_data/add_card_screen.dart';
import 'package:it_fin_cloaca/features/presentation/pages/my_data/my_data_screen.dart';
import 'package:it_fin_cloaca/features/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:it_fin_cloaca/features/presentation/pages/splash/splash_screen.dart';

import '../../features/presentation/pages/about_us/about_us_screen.dart';
import '../../features/presentation/pages/documents/documents_screen.dart';
import '../../features/presentation/pages/home/home_screen.dart';
import '../../features/presentation/pages/loan_terms/loan_terms_screen.dart';
import '../../features/presentation/pages/payment_schedule/payment_schedule_screen.dart';
import '../../features/presentation/pages/pdf_viewer/pdf_viewer_screen.dart';
import '../../features/presentation/pages/settings/settings_screen.dart';
import '../../features/presentation/pages/webview/webview_screen.dart';
import '../theme/app_transitions.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.splash,
  navigatorKey: rootNavigatorKey,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => BlocProvider(
        create: (context) => getIt.get<SplashCubit>(),
        child: const SplashScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      pageBuilder: (context, state) => AppTransitions.fade(
        BlocProvider(
          create: (_) => getIt.get<OnboardingCubit>(),
          child: const OnboardingScreen(),
        ),
        state,
      ),
    ),
    GoRoute(
      path: AppRoutes.auth,
      pageBuilder: (context, state) => AppTransitions.fade(
        MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt.get<AuthStepsCubit>()),
            BlocProvider(create: (context) => getIt.get<TimerCubit>()),
          ],
          child: AuthScreen(),
        ),
        state,
      ),
    ),
    GoRoute(
      path: AppRoutes.webView,
      pageBuilder: (context, state) => AppTransitions.cupertinoPage(
        WebViewScreen(url: state.extra as String),
        state,
      ),
    ),
    GoRoute(
      path: AppRoutes.pdfViewer,
      pageBuilder: (context, state) => AppTransitions.cupertinoPage(
        PdfViewerScreen(url: state.extra as String),
        state,
      ),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(lazy: false, create: (_) => getIt.get<HomeCubit>()),
            BlocProvider(create: (_) => getIt.get<PaymentsScheduleCubit>()),
            BlocProvider(create: (_) => getIt.get<DocumentsCubit>()),
          ],
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) =>
              AppTransitions.cupertinoPage(HomeScreen(), state),
          routes: [
            GoRoute(
              path: AppRoutes.getHomeRoutesPath(AppRoutes.paymentSchedule),
              pageBuilder: (context, state) =>
                  AppTransitions.cupertinoPage(PaymentScheduleScreen(), state),
            ),
            GoRoute(
              path: AppRoutes.getHomeRoutesPath(AppRoutes.settings),
              pageBuilder: (context, state) => AppTransitions.cupertinoPage(
                BlocProvider(
                  create: (context) => getIt.get<SettingsCubit>(),
                  child: SettingsScreen(),
                ),
                state,
              ),
            ),
            ShellRoute(
              builder: (context, state, child) {
                return BlocProvider(
                  create: (context) {
                    final user = state.extra as UserModel?;
                    return getIt.get<MyDataCubit>(param1: user);
                  },
                  child: child,
                );
              },
              routes: [
                GoRoute(
                  path: AppRoutes.getHomeRoutesPath(AppRoutes.myData),
                  pageBuilder: (context, state) =>
                      AppTransitions.cupertinoPage(MyDataScreen(), state),
                ),
                GoRoute(
                  path: AppRoutes.getHomeRoutesPath(AppRoutes.addCard),
                  pageBuilder: (context, state) =>
                      AppTransitions.cupertinoPage(AddCardScreen(), state),
                ),
              ],
            ),
            GoRoute(
              path: AppRoutes.getHomeRoutesPath(AppRoutes.loanTerms),
              pageBuilder: (context, state) => AppTransitions.cupertinoPage(
                BlocProvider(
                  create: (context) => getIt.get<LoanTermsCubit>(),
                  child: LoanTermsScreen(),
                ),
                state,
              ),
            ),
            GoRoute(
              path: AppRoutes.getHomeRoutesPath(AppRoutes.aboutUs),
              pageBuilder: (context, state) =>
                  AppTransitions.cupertinoPage(AboutUsScreen(), state),
            ),
            GoRoute(
              path: AppRoutes.getHomeRoutesPath(AppRoutes.documents),
              pageBuilder: (context, state) =>
                  AppTransitions.cupertinoPage(DocumentsScreen(), state),
            ),
          ],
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
          style: AppTextStyles.f20w500.copyWith(color: Colors.red),
        ),
      ),
    ),
  ),
);
