import 'package:dio/dio.dart';
import 'package:it_fin_cloaca/core/data/remote/base_remote_api_impl.dart.dart';
import 'package:it_fin_cloaca/core/server/server_config.dart';
import 'package:it_fin_cloaca/features/data/models/app_info/app_info_model.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_exception.dart';

abstract class AppInfoRemoteDataSource {
  Future<Either<AppException, AppInfoModel>> getAppInfo();
  Future<Either<AppException, AppInfoModel>> postAppInfo(AppInfoModel appInfo);
}

class AppInfoRemoteDataSourceImpl
    with BaseRemoteApiMixin
    implements AppInfoRemoteDataSource {
  final Dio _dio;

  AppInfoRemoteDataSourceImpl(this._dio);
  @override
  Future<Either<AppException, AppInfoModel>> getAppInfo() {
    return safeRequest(() async {
      final resp = await _dio.get(ServerConfig.appInfoCloaca);
      return parseResponse(resp, AppInfoModel.fromJson);
    });
  }

  @override
  Future<Either<AppException, AppInfoModel>> postAppInfo(AppInfoModel appInfo) {
    return safeRequest(() async {
      final resp = await _dio.post(
        ServerConfig.appInfoCloaca,
        data: {"data": appInfo.toJson()},
      );
      return parseResponse(resp, AppInfoModel.fromJson);
    });
  }
}
