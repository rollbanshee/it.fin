import '../../domain/entities/user/user_entity.dart';
import '../models/user/user_model.dart';

extension UserEntityX on UserEntity {
  UserModel toModel() {
    return UserModel(phone: phone, name: name, birthDate: birthDate);
  }
}

extension UserModelX on UserModel {
  UserEntity toEntity() {
    return UserEntity(phone: phone, name: name, birthDate: birthDate);
  }
}
