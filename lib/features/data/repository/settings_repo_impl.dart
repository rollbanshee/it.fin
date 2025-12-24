import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/data/models/settings/settings_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/repo/base_repo.dart';
import '../../domain/repository/settings_repo.dart';
import '../datasources/local/user_local_data_source.dart';

class SettingsRepoImpl with BaseRepo implements SettingsRepo {
  SettingsRepoImpl(this._localUser, this._appInfoRepo);
  final UserLocalDataSource _localUser;
  final AppInfoRepo _appInfoRepo;

  @override
  Future<Either<AppException, SettingsModel>> getSettings() async {
    return guard(() async {
      final localUser = _localUser.getUser();
      if (localUser != null) {
        return localUser.settings;
      }
      final settings = _appInfoRepo.cached?.user.settings ?? SettingsModel();
      return settings;
    });
  }

  @override
  Future<Either<AppException, SettingsModel>> setSettings(
    SettingsModel settings,
  ) async {
    return guardEither(() async {
      final localUser = _localUser.getUser();

      if (localUser != null && localUser.isActiveLocal) {
        final updatedSettings = localUser.settings.copyWith(
          notifEnabled: !localUser.settings.notifEnabled,
        );
        final updatedUser = localUser.copyWith(settings: updatedSettings);
        await _localUser.saveUser(updatedUser);
        return Right(updatedSettings);
      }

      final cached = _appInfoRepo.cached;
      if (cached == null) {
        return Left(AppException('AppInfo не загружен'));
      }

      final appInfoUser = cached.user;
      final appInfoUserSettings = appInfoUser.settings;
      final updatedAppInfo = cached.copyWith(
        user: appInfoUser.copyWith(
          settings: appInfoUserSettings.copyWith(
            notifEnabled: !appInfoUserSettings.notifEnabled,
          ),
        ),
      );

      final result = await _appInfoRepo.postAppInfo(updatedAppInfo);

      return result.map((f) => f.user.settings);
    });
  }
}
