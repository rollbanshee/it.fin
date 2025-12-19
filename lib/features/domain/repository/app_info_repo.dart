import 'package:dartz/dartz.dart';

import '../../../core/error/exception.dart';
import '../../data/models/app_info/app_info_model.dart';

abstract class AppInfoRepo {
  Future<Either<AppException, AppInfoModel>> getAppInfo();
  AppInfoModel? get cached;
}
