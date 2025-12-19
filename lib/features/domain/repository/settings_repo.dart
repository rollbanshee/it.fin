import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';

import '../../../core/error/exception.dart';
import '../../data/models/settings/settings_model.dart';

abstract class SettingsRepo {
  Future<Either<AppException, SettingsModel>> getSettings();
  Future<Either<AppException, UserModel>> setSettings(SettingsModel settings);
}
