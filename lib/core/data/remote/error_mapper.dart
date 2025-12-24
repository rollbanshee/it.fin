import 'package:dio/dio.dart';

import '../../error/app_exception.dart';

class ErrorMapper {
  static AppException map(Object error) {
    if (error is DioException) {
      return _fromDio(error);
    }

    return const AppException('Неизвестная ошибка', type: AppErrorType.unknown);
  }

  static AppException _fromDio(DioException e) {
    final status = e.response?.statusCode;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppException(
          'Превышено время ожидания',
          type: AppErrorType.timeout,
        );

      case DioExceptionType.connectionError:
        return const AppException(
          'Нет интернет соединения',
          type: AppErrorType.network,
        );

      case DioExceptionType.badResponse:
        return _fromStatusCode(status, e);

      default:
        return const AppException(
          'Неизвестная ошибка сети',
          type: AppErrorType.unknown,
        );
    }
  }

  static AppException _fromStatusCode(int? code, DioException e) {
    final message =
        e.response?.data?['message']?.toString() ?? 'Ошибка сервера';

    switch (code) {
      case 401:
        return AppException(message, type: AppErrorType.unauthorized);
      case 403:
        return AppException(message, type: AppErrorType.forbidden);
      case 404:
        return AppException(message, type: AppErrorType.notFound);
      case 422:
        return AppException(message, type: AppErrorType.validation);
      case 500:
      case 502:
      case 503:
        return AppException(message, type: AppErrorType.server);
      default:
        return AppException(
          message,
          type: AppErrorType.unknown,
          statusCode: code,
        );
    }
  }
}
