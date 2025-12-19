import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/data/datasources/remote/app_info_remote_data_source.dart';

import '../../../core/error/exception.dart';
import '../../domain/repository/app_info_repo.dart';
import '../models/app_info/app_info_model.dart';

class AppInfoRepoImpl implements AppInfoRepo {
  final AppInfoRemoteDataSource remote;
  AppInfoModel? _cache;

  AppInfoRepoImpl(this.remote);

  @override
  AppInfoModel? get cached => _cache;

  @override
  Future<Either<AppException, AppInfoModel>> getAppInfo() async {
    final result = await remote.getAppInfo();
    return result.map((data) {
      _cache = data;
      return data;
    });
  }
}
