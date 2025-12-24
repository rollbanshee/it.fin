import 'package:dartz/dartz.dart';

import '../../../core/error/app_exception.dart';
import '../../data/models/app_info/app_info_model.dart';

abstract class AppInfoRepo {
  Future<Either<AppException, AppInfoModel>> getAppInfo();
  Future<Either<AppException, AppInfoModel>> postAppInfo(AppInfoModel appInfo);
  AppInfoModel? get cached;
}
