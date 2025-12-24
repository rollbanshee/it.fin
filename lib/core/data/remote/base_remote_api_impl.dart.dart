import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../error/app_exception.dart';
import '../models/api_response.dart';
import 'error_mapper.dart';

mixin BaseRemoteApiMixin {
  Future<Either<AppException, T>> safeRequest<T>(
    Future<T> Function() request,
  ) async {
    try {
      final result = await request();
      return Right(result);
    } catch (e) {
      return Left(ErrorMapper.map(e));
    }
  }

  T parseResponse<T>(
    Response response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final body = response.data as Map<String, dynamic>;
    return ApiResponse.fromJson(body, fromJson).data;
  }
}
