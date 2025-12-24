import 'package:dartz/dartz.dart';

import '../../../core/error/app_exception.dart';
import '../../data/models/settings/settings_model.dart';

abstract class SettingsRepo {
  Future<Either<AppException, SettingsModel>> getSettings();
  Future<Either<AppException, SettingsModel>> setSettings(
    SettingsModel settings,
  );
}
