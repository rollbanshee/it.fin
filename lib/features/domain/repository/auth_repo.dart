import '../entities/user/user_entity.dart';

abstract class AuthRepository {
  Future<void> saveUser(UserEntity user);
  UserEntity? getSavedUser();
  Future<void> clearUser();
}
