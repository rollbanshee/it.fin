// ignore_for_file: use_rethrow_when_possible

import 'package:dartz/dartz.dart';

import '../error/app_exception.dart';
import '../utils/app_logger.dart';

mixin BaseRepo {
  Future<Either<AppException, T>> guard<T>(
    Future<T> Function() action, {
    String? tag,
  }) async {
    try {
      final result = await action();
      return Right(result);
    } on AppException catch (e, st) {
      _log(e, st, tag);
      return Left(e);
    } catch (e, st) {
      _log(e, st, tag);
      return Left(
        AppException('Неожиданная ошибка', type: AppErrorType.unknown),
      );
    }
  }

  Future<Either<AppException, T>> guardEither<T>(
    Future<Either<AppException, T>> Function() action, {
    String? tag,
  }) async {
    try {
      return await action();
    } on AppException catch (e, st) {
      _log(e, st, tag);
      return Left(e);
    } catch (e, st) {
      _log(e, st, tag);
      return Left(
        AppException('Неожиданная ошибка', type: AppErrorType.unknown),
      );
    }
  }

  void _log(Object e, StackTrace st, String? tag) {
    appLogger.e(tag ?? runtimeType.toString(), error: e, stackTrace: st);
  }
}
