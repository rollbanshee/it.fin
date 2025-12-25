import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:it_fin_cloaca/core/theme/app_assets.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/error/app_exception.dart';
import '../../models/app_info/app_info_model.dart';
import '../remote/app_info_remote_data_source.dart';

class AppInfoLocalFileDataSourceImpl implements AppInfoRemoteDataSource {
  static const _assetPath = AppAssets.cloacaData;
  static const _fileName = 'cloaca_structure.json';

  Future<File> _getLocalFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<void> _ensureFileExists() async {
    final file = await _getLocalFile();
    if (!await file.exists()) {
      final seed = await rootBundle.loadString(_assetPath);
      await file.writeAsString(seed);
    }
  }

  @override
  Future<Either<AppException, AppInfoModel>> getAppInfo() async {
    try {
      await _ensureFileExists();
      final file = await _getLocalFile();
      final content = await file.readAsString();
      final jsonMap = json.decode(content) as Map<String, dynamic>;

      return Right(AppInfoModel.fromJson(jsonMap['data']));
    } catch (e) {
      return Left(AppException('Local file read error'));
    }
  }

  @override
  Future<Either<AppException, AppInfoModel>> postAppInfo(
    AppInfoModel appInfo,
  ) async {
    try {
      await _ensureFileExists();
      final file = await _getLocalFile();

      final newJson = {'data': appInfo.toJson()};

      await file.writeAsString(json.encode(newJson), flush: true);

      return Right(appInfo);
    } catch (e) {
      return Left(AppException('Local file write error'));
    }
  }
}
