import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/app_logger.dart';

class PrefsService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (e, st) {
      appLogger.e('PrefsService.clearData failed', error: e, stackTrace: st);
    }
  }

  Future<bool> saveData({required String key, required dynamic value}) async {
    try {
      appLogger.d(value);
      if (value is String) {
        return await _prefs.setString(key, value);
      }
      if (value is int) return await _prefs.setInt(key, value);
      if (value is bool) return await _prefs.setBool(key, value);
      if (value is List<String>) return await _prefs.setStringList(key, value);

      return await _prefs.setDouble(key, value);
    } catch (e, st) {
      appLogger.e(
        'PrefsService.saveData($key) failed',
        error: e,
        stackTrace: st,
      );
      return false;
    }
  }

  dynamic getData(String key) {
    try {
      final data = _prefs.get(key);
      appLogger.d(data);
      return data;
    } catch (e, st) {
      appLogger.e(
        'PrefsService.getData($key) failed',
        error: e,
        stackTrace: st,
      );
      return null;
    }
  }

  Future removeData({required String key}) async {
    try {
      return await _prefs.remove(key);
    } catch (e, st) {
      appLogger.e(
        'PrefsService.removeData($key) failed',
        error: e,
        stackTrace: st,
      );
      return false;
    }
  }

  Future clearData() async {
    try {
      await _prefs.clear();
    } catch (e, st) {
      appLogger.e('PrefsService.clearData failed', error: e, stackTrace: st);
    }
  }
}
