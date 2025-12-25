import 'package:get_it/get_it.dart';
import 'package:it_fin_cloaca/core/router/redirect_service.dart';
import 'package:it_fin_cloaca/core/server/server_config.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/app_info_local_file_data_source.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/onboarding_local_data_source.dart';
import 'package:it_fin_cloaca/features/data/datasources/remote/app_info_remote_data_source.dart';
import 'package:it_fin_cloaca/features/data/repository/documents_repo_impl.dart';
import 'package:it_fin_cloaca/features/data/repository/home_repo_impl.dart';
import 'package:it_fin_cloaca/features/data/repository/loan_terms_repo_impl.dart';
import 'package:it_fin_cloaca/features/data/repository/payments_repo_impl.dart';
import 'package:it_fin_cloaca/features/data/repository/settings_repo_impl.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';
import 'package:it_fin_cloaca/features/domain/repository/home_repo.dart';
import 'package:it_fin_cloaca/features/domain/repository/loan_terms_repo.dart';
import 'package:it_fin_cloaca/features/presentation/logic/documents/documents_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/loan_terms/loan_terms_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/my_data/my_data_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/payments_schedule/payments_schedule_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/settings/settings_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/splash/splash_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/calculator/calculator_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/home/home/home_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/onboarding/onboarding_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/logic/timer/timer_cubit.dart';

import '../../features/data/datasources/local/auth_local_data_source.dart';
import '../../features/data/datasources/local/user_local_data_source.dart';
import '../../features/data/models/user/user_model.dart';
import '../../features/data/repository/app_info_repo_impl.dart';
import '../../features/data/repository/auth_repo_impl.dart';
import '../../features/domain/repository/auth_repo.dart';
import '../../features/domain/repository/documents_repo.dart';
import '../../features/domain/repository/payments_repo.dart';
import '../../features/domain/repository/settings_repo.dart';
import '../../features/presentation/logic/auth_steps/auth_steps_cubit.dart';
import '../data/local/prefs_service.dart';
import '../data/remote/dio_factory.dart';

final GetIt getIt = GetIt.instance;

Future<void> initDI() async {
  getIt.registerLazySingleton(() => PrefsService());
  if (!ServerConfig.useMock) getIt.registerLazySingleton(() => createDio());
  getIt.registerLazySingleton(() => RedirectService(getIt(), getIt()));
  _registerDataSources();
  _registerRepositories();
  _registerCubitsBlocs();
}

// datasources
void _registerDataSources() {
  getIt.registerLazySingleton(() => OnboardingLocalDataSource(getIt()));
  getIt.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(getIt()),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(getIt()),
  );
  getIt.registerLazySingleton<AppInfoRemoteDataSource>(
    () => ServerConfig.useMock
        ? AppInfoLocalFileDataSourceImpl()
        : AppInfoRemoteDataSourceImpl(getIt()),
  );
}

// repositories
void _registerRepositories() {
  getIt.registerLazySingleton<AppInfoRepo>(() => AppInfoRepoImpl(getIt()));
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(getIt(), getIt(), getIt()),
  );
  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(getIt(), getIt(), getIt()),
  );
  getIt.registerLazySingleton<SettingsRepo>(
    () => SettingsRepoImpl(getIt(), getIt()),
  );
  getIt.registerLazySingleton<LoanTermsRepo>(
    () => LoanTermsRepoImpl(getIt(), getIt()),
  );
  getIt.registerLazySingleton<DocumentsRepo>(() => DocumentsRepoImpl(getIt()));
  getIt.registerLazySingleton<PaymentsRepo>(
    () => PaymentsRepoImpl(getIt(), getIt()),
  );
}

// cubits&blocs
void _registerCubitsBlocs() {
  getIt.registerFactory(() => HomeCubit(getIt(), getIt()));
  getIt.registerFactory(() => SplashCubit(getIt()));
  getIt.registerFactory(() => AuthStepsCubit(getIt()));
  getIt.registerFactory(() => OnboardingCubit(getIt(), getIt()));
  getIt.registerFactory(() => CalculatorCubit(getIt(), getIt()));
  getIt.registerFactoryParam<MyDataCubit, UserModel?, void>(
    (user, _) => MyDataCubit(user, getIt()),
  );
  getIt.registerFactory(() => SettingsCubit(getIt()));
  getIt.registerFactory(() => LoanTermsCubit(getIt(), getIt()));
  getIt.registerFactory(() => DocumentsCubit(getIt()));
  getIt.registerFactory(() => PaymentsScheduleCubit(getIt()));
  getIt.registerFactory(() => TimerCubit());
}
