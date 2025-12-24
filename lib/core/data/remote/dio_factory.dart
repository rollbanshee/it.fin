import 'package:dio/dio.dart';
import 'package:it_fin_cloaca/core/server/server_config.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

Dio createDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ServerConfig.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  dio.interceptors.addAll([
    // AuthInterceptor(local),
    TalkerDioLogger(settings: TalkerDioLoggerSettings()),
  ]);

  return dio;
}

// class AuthInterceptor extends Interceptor {
//   final UserLocalDataSource _userLocalDataSource;

//   AuthInterceptor(this._userLocalDataSource);

//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//     final token = _userLocalDataSource.getToken();
//     if (token != null) {
//       options.headers['Authorization'] = 'Bearer $token';
//     }
//     handler.next(options);
//   }
// }
