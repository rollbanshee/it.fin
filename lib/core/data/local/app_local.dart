import 'package:it_fin_cloaca/core/data/local/prefs_service.dart';

class AppLocal extends PrefsService {
  AppLocal._internal();
  static final AppLocal _instance = AppLocal._internal();
  static AppLocal get instance => _instance;

  static const _token = 'TOKEN';
  static const _onboardingIsShown = 'ONBOARDINGISSHOWN';

  Future<void> saveToken(String token) async {
    await saveData(key: _token, value: token);
  }

  String getToken() {
    final token = getData(_token);
    return token ?? '';
  }

  Future<void> setOnboardingShown(bool shown) async {
    await saveData(key: _onboardingIsShown, value: shown);
  }

  bool getOnboardingShown() {
    final shown = getData(_onboardingIsShown);
    return shown ?? false;
  }
}
