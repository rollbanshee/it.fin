import 'package:dartz/dartz.dart';

import '../../../core/error/app_exception.dart';

abstract class AuthRepo {
  Future<Either<AppException, bool>> sendSmsCode(String phone);
  Future<Either<AppException, bool>> verifySmsCode(String phone, String code);
  Future<Either<AppException, bool>> registerUser(
    String phone,
    String fio,
    String birthDate,
  );
}
