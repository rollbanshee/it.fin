import '../../../../core/data/local/prefs_service.dart';

abstract class AuthLocalDataSource {
  String? getToken();
  Future<bool> saveToken(String token);
  Future<void> clearToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final PrefsService prefs;

  AuthLocalDataSourceImpl(this.prefs);

  static const _tokenKey = 'TOKEN';

  @override
  String? getToken() {
    return prefs.getData(_tokenKey) as String?;
  }

  @override
  Future<bool> saveToken(String token) async {
    return await prefs.saveData(key: _tokenKey, value: token);
  }

  @override
  Future<void> clearToken() async {
    return await prefs.removeData(key: _tokenKey);
  }
}
