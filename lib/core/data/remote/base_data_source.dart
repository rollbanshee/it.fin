import 'package:dartz/dartz.dart';
import '../../error/exception.dart';

abstract class BaseDataSource {
  Future<Either<AppException, T>> safeRequest<T>(
    Future<T> Function() request,
  ) async {
    try {
      final result = await request();
      return Right(result);
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(AppException('Unexpected error: $e'));
    }
  }
}
