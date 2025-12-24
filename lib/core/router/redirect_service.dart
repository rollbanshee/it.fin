import '../../features/data/datasources/local/auth_local_data_source.dart';
import '../../features/data/datasources/local/onboarding_local_data_source.dart';
import 'app_routes.dart';

class RedirectService {
  final OnboardingLocalDataSource _onboardingLocalDataSource;
  final AuthLocalDataSource _authLocalDataSource;

  RedirectService(this._onboardingLocalDataSource, this._authLocalDataSource);

  String initRouteCheck() {
    if (!_onboardingLocalDataSource.isShown) return AppRoutes.onboarding;
    if (_authLocalDataSource.getToken() == null) return AppRoutes.auth;
    return AppRoutes.home;
  }
}
