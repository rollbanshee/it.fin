import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/user_local_data_source.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../features/data/datasources/local/onboarding_local_data_source.dart';
import 'app_routes.dart';

class RedirectService {
  final OnboardingLocalDataSource _onboardingLocalDataSource;
  final UserLocalDataSource _userLocalDataSource;
  final AppInfoRepo _appInfoRepo;

  RedirectService(
    this._onboardingLocalDataSource,
    this._userLocalDataSource,
    this._appInfoRepo,
  );

  String? routeCheck(GoRouterState state) {
    final location = state.matchedLocation;
    final cached = _appInfoRepo.cached;
    if (!_onboardingLocalDataSource.isShown) return AppRoutes.onboarding;
    if (_userLocalDataSource.getUser() == null) return AppRoutes.auth;
    if (location == AppRoutes.splash && cached != null) {
      return AppRoutes.home;
    }
    return null;
  }
}
