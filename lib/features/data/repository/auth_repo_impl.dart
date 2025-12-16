import 'package:it_fin_cloaca/features/data/mappers/user_mapper.dart';

import '../../domain/entities/user/user_entity.dart';
import '../../domain/repository/auth_repo.dart';
import '../datasources/local/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required this.local});
  final AuthLocalDataSource local;
  @override
  Future<void> saveUser(UserEntity user) async {
    await local.saveUser(user.toModel());
  }

  @override
  UserEntity? getSavedUser() {
    final model = local.getUser();
    return model?.toEntity();
  }

  @override
  Future<void> clearUser() async {
    await local.clearUser();
  }
}
