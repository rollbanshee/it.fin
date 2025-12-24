import 'package:logger/logger.dart';

final appLogger = Logger(printer: _BrightErrorPrinter());

class _BrightErrorPrinter extends LogPrinter {
  final PrettyPrinter _printer = PrettyPrinter(colors: false);

  @override
  List<String> log(LogEvent event) {
    final lines = _printer.log(event);

    if (event.level == Level.error) {
      return lines.map((l) => '\x1B[91m$l\x1B[0m').toList();
    }

    return lines;
  }
}
