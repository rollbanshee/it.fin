import 'dart:convert';

import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';

import '../../../../core/data/local/prefs_service.dart';

abstract class UserLocalDataSource {
  Future<bool> saveUser(UserModel user);
  UserModel? getUser();
  Future<void> clearUser();
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final PrefsService prefs;

  UserLocalDataSourceImpl(this.prefs);

  static const _userKey = 'USER';

  @override
  Future<bool> saveUser(UserModel user) async {
    return await prefs.saveData(
      key: _userKey,
      value: jsonEncode(user.toLocalJson()),
    );
  }

  @override
  UserModel? getUser() {
    final jsonString = prefs.getData(_userKey) as String?;
    if (jsonString == null) return null;
    final Map<String, dynamic> json =
        jsonDecode(jsonString) as Map<String, dynamic>;
    return UserModel.fromLocalJson(json);
  }

  @override
  Future<void> clearUser() async {
    return await prefs.removeData(key: _userKey);
  }
}
