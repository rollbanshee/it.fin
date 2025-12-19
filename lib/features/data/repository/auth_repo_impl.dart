import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/exception.dart';
import '../../data/models/user/user_model.dart';
import '../../domain/repository/auth_repo.dart';
import '../../domain/repository/home_repo.dart';
import '../datasources/local/user_local_data_source.dart';

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this._local, this._appInfoRepo, this._homeRepo);
  final UserLocalDataSource _local;
  final AppInfoRepo _appInfoRepo;
  final HomeRepo _homeRepo;

  @override
  Future<Either<AppException, bool>> sendSmsCode(String phone) async {
    return _appInfoRepo.getAppInfo().then(
      (result) => result.fold((e) => Left(e), (appInfo) {
        if (phone == appInfo.regPhoneNumber ||
            phone == appInfo.authPhoneNumber) {
          return Right(true);
        } else {
          return Left(AppException('Данный номер не действителен'));
        }
      }),
    );
  }

  @override
  Future<Either<AppException, bool>> verifySmsCode(
    String phone,
    String code,
  ) async {
    final result = await _appInfoRepo.getAppInfo();
    if (result.isLeft()) return result as Left<AppException, bool>;

    final appInfo = result.getOrElse(() => throw UnimplementedError());

    if (code != appInfo.authSmsCode) {
      return Left(AppException('Неверный код подтверждения'));
    }

    final isRegistered = appInfo.authPhoneNumber.contains(phone);

    if (isRegistered) {
      final cached = _appInfoRepo.cached;
      if (cached?.user != null) {
        final user = UserModel(
          phone: phone,
          fio: cached!.user.fio,
          birthDate: cached.user.birthDate,
          cards: cached.user.cards,
          order: cached.order,
        );

        await _local.saveUser(user);
        _homeRepo.setCachedUser(user);
      }
    }

    return Right(isRegistered);
  }

  @override
  Future<Either<AppException, bool>> registerUser(
    String phone,
    String fio,
    String birthDate,
  ) async {
    try {
      final cards = _appInfoRepo.cached?.user.cards ?? [];
      final user = UserModel(
        phone: phone,
        fio: fio,
        birthDate: birthDate,
        cards: cards,
        order: null,
      );

      await _local.saveUser(user);
      _homeRepo.setCachedUser(user);

      return Right(true);
    } catch (e) {
      return Left(AppException('Ошибка регистрации пользователя'));
    }
  }
}
