import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:it_fin_cloaca/core/logger/logger.dart';
import 'package:it_fin_cloaca/core/theme/app_assets.dart';
import 'package:it_fin_cloaca/features/data/models/app_info/app_info_model.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/data/remote/base_data_source.dart';
import '../../../../core/error/exception.dart';

abstract class AppInfoRemoteDataSource {
  Future<Either<AppException, AppInfoModel>> getAppInfo();
}

class AppInfoRemoteDataSourceImpl extends BaseDataSource
    implements AppInfoRemoteDataSource {
  @override
  Future<Either<AppException, AppInfoModel>> getAppInfo() {
    return safeRequest(() async {
      try {
        // пока ждём метода получения из сети, загружаем из локального json
        final jsonString = await rootBundle.loadString(AppAssets.cloacaData);
        final Map<String, dynamic> decoded = jsonDecode(jsonString);
        log.i('decoded app_info.json: $decoded');
        return AppInfoModel.fromJson(decoded['data']);
      } catch (e) {
        throw AppException('Failed to load app_info.json: $e');
      }
    });
  }
}
