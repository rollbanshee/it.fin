import 'package:get_it/get_it.dart';
import 'package:it_fin_cloaca/core/router/redirect_service.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/onboarding_local_data_source.dart';
import 'package:it_fin_cloaca/features/presentation/logic/user_manage/app_service_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/calculator/calculator_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/profile/profile_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/onboarding/onboarding_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/timer/timer_cubit.dart';

import '../../features/data/datasources/local/auth_local_data_source.dart';
import '../../features/data/repository/auth_repo_impl.dart';
import '../../features/domain/repository/auth_repo.dart';
import '../../features/presentation/logic/auth_steps/auth_steps_cubit.dart';
import '../data/local/prefs_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> initDI() async {
  getIt.registerLazySingleton<PrefsService>(() => PrefsService());

  getIt.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSource(getIt()),
  );

  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(getIt()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(local: getIt()),
  );

  getIt.registerLazySingleton(() => RedirectService(getIt(), getIt()));

  getIt.registerLazySingleton(() => UserManageCubit(getIt()));
  getIt.registerFactory(() => AuthStepsCubit(getIt()));
  getIt.registerFactory(() => OnboardingCubit(getIt()));
  getIt.registerFactory(() => CalculatorCubit());
  getIt.registerFactory(() => TimerCubit());
  getIt.registerFactory(() => ProfileCubit());
}
