enum AppErrorType { network, parsing, cache, validation, unknown, unauthorized }

class AppException implements Exception {
  final String message;
  final AppErrorType type;

  const AppException(this.message, {this.type = AppErrorType.unknown});
}
