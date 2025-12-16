import 'package:it_fin_cloaca/features/domain/repository/auth_repo.dart';

import '../../features/data/datasources/local/onboarding_local_data_source.dart';
import 'app_routes.dart';

class RedirectService {
  final OnboardingLocalDataSource _onboardingLocalDataSource;
  final AuthRepository _authRepository;

  RedirectService(this._onboardingLocalDataSource, this._authRepository);

  String? routeCheck() {
    final onboardingShown = _onboardingLocalDataSource.isShown;
    final user = _authRepository.getSavedUser();
    if (!onboardingShown) return AppRoutes.onboarding;
    if (user == null) return AppRoutes.auth;
    return null;
  }
}
