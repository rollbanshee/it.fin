import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/data/models/settings/settings_model.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/home_repo.dart';

import '../../../core/error/exception.dart';
import '../../domain/repository/settings_repo.dart';
import '../datasources/local/user_local_data_source.dart';

class SettingsRepoImpl implements SettingsRepo {
  SettingsRepoImpl(this._local, this._homeRepo);
  final UserLocalDataSource _local;
  final HomeRepo _homeRepo;

  @override
  Future<Either<AppException, SettingsModel>> getSettings() async {
    try {
      final settings = _local.getUser()?.settings ?? SettingsModel();
      return Right(settings);
    } catch (e) {
      return Left(AppException('Ошибка при получении денег: $e'));
    }
  }

  @override
  Future<Either<AppException, UserModel>> setSettings(
    SettingsModel settings,
  ) async {
    try {
      final updatedUser = _local.getUser()?.copyWith(settings: settings);
      if (updatedUser != null) {
        await _local.saveUser(updatedUser);
        _homeRepo.setCachedUser(updatedUser);

        return Right(updatedUser);
      } else {
        return Left(
          AppException(
            'Пользователь не найден',
            type: AppErrorType.unauthorized,
          ),
        );
      }
    } catch (e) {
      return Left(AppException('Произошла ошибка при сохранении настроек: $e'));
    }
  }
}
