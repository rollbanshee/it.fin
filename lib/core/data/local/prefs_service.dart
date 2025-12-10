import 'package:it_fin_cloaca/core/logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (e, stack) {
      log.e('Ошибка инициализации SharedPreferences: $e');
      log.e(stack);
      rethrow;
    }
  }

  Future<bool> saveData({required String key, required dynamic value}) async {
    try {
      if (value is String) {
        return await _prefs.setString(key, value);
      }
      if (value is int) return await _prefs.setInt(key, value);
      if (value is bool) return await _prefs.setBool(key, value);
      if (value is List<String>) return await _prefs.setStringList(key, value);

      return await _prefs.setDouble(key, value);
    } catch (e, stack) {
      log.e('Ошибка при saveData($key): $e');
      log.e(stack);
      rethrow;
    }
  }

  dynamic getData(String key) {
    try {
      return _prefs.get(key);
    } catch (e, stack) {
      log.e('Ошибка при getData($key): $e');
      log.e(stack);
      rethrow;
    }
  }

  Future removeData({required String key}) async {
    try {
      return await _prefs.remove(key);
    } catch (e, stack) {
      log.e('Ошибка при remove($key): $e');
      log.e(stack);
      rethrow;
    }
  }

  Future clearData() async {
    try {
      await _prefs.clear();
    } catch (e, stack) {
      log.e('Ошибка при clear(): $e');
      log.e(stack);
      rethrow;
    }
  }
}
