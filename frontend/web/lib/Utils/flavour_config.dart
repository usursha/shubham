import 'package:flutter_dotenv/flutter_dotenv.dart';

class FlavorConfig {
  static String get flavor => dotenv.env['FLAVOR'] ?? 'development';
  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? '';
}
