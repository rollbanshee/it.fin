import 'package:flutter_dotenv/flutter_dotenv.dart';

class ServerConfig {
  static final baseUrl = dotenv.env['BASE_URL'] ?? '';
  static final useMock = true;
  static const appInfoCloaca = 'clients/cloaca';
}
