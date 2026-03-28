// lib/core/services/session_storage_service.dart
import 'package:universal_html/html.dart' as html;

class SessionStorageService {
  static const _authTokenKey = 'auth_token';

  static String? getAuthToken() {
    return html.window.sessionStorage[_authTokenKey];
  }

  static void saveAuthToken(String token) {
    html.window.sessionStorage[_authTokenKey] = token;
  }

  static void clearAuthToken() {
    html.window.sessionStorage.remove(_authTokenKey);
  }

  static void clearAll() {
    html.window.sessionStorage.clear();
  }
}
