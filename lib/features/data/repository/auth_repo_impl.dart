import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/core/repo/base_repo.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/app_exception.dart';
import '../../data/models/user/user_model.dart';
import '../../domain/repository/auth_repo.dart';
import '../datasources/local/auth_local_data_source.dart';
import '../datasources/local/user_local_data_source.dart';

class AuthRepoImpl with BaseRepo implements AuthRepo {
  AuthRepoImpl(this._appInfoRepo, this._localUser, this._localAuth);
  final UserLocalDataSource _localUser;
  final AuthLocalDataSource _localAuth;
  final AppInfoRepo _appInfoRepo;
  final _someToken = 'someToken';

  @override
  Future<Either<AppException, bool>> sendSmsCode(String phone) async {
    return guardEither(() async {
      final result = await _appInfoRepo.getAppInfo();
      return result.fold(Left.new, (appInfo) {
        final valid =
            phone == appInfo.regPhoneNumber || phone == appInfo.authPhoneNumber;

        return valid
            ? const Right(true)
            : Left(AppException('Данный номер не действителен'));
      });
    });
  }

  @override
  Future<Either<AppException, bool>> verifySmsCode(
    String phone,
    String code,
  ) async {
    return guardEither(() async {
      final result = await _appInfoRepo.getAppInfo();

      return result.fold(Left.new, (appInfo) async {
        if (code != appInfo.authSmsCode) {
          return Left(AppException('Неверный код подтверждения'));
        }
        final localUser = _localUser.getUser();
        final hasLocalUser = localUser != null;
        final isAuth = appInfo.authPhoneNumber.contains(phone);

        await _localAuth.saveToken(_someToken);

        if (hasLocalUser) {
          await _localUser.saveUser(localUser.copyWith(isActiveLocal: !isAuth));
        }

        return Right(isAuth || hasLocalUser);
      });
    });
  }

  @override
  Future<Either<AppException, bool>> registerUser(
    String phone,
    String fio,
    String birthDate,
  ) async {
    return guard(() async {
      final user = UserModel(
        phone: phone,
        fio: fio,
        birthDate: birthDate,
        isActiveLocal: true,
      );
      await _localAuth.saveToken(_someToken);
      await _localUser.saveUser(user);
      return true;
    });
  }
}
