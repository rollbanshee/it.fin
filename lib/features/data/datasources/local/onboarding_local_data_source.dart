import '../../../../core/data/local/prefs_service.dart';

class OnboardingLocalDataSource {
  final PrefsService prefs;
  static const _key = 'ONBOARDING_SHOWN';

  OnboardingLocalDataSource(this.prefs);

  bool get isShown => prefs.getData(_key) as bool? ?? false;

  Future<bool> setShown(bool shown) async {
    return await prefs.saveData(key: _key, value: shown);
  }
}
