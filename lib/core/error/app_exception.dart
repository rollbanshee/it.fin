enum AppErrorType {
  network,
  timeout,
  unauthorized,
  forbidden,
  notFound,
  validation,
  server,
  unknown,
}

class AppException {
  final String message;
  final AppErrorType? type;
  final int? statusCode;

  const AppException(this.message, {this.type, this.statusCode});
}
