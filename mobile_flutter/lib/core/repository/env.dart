/// Build-time settings. Override with --dart-define=API_URL=...
class Env {
  /// 10.0.2.2 is the host machine from the Android emulator.
  static const apiUrl = String.fromEnvironment('API_URL', defaultValue: 'http://10.0.2.2:3000/api/v1');

  /// Socket.IO server (same host as the API, without /api/v1).
  static String get socketUrl => apiUrl.replaceFirst(RegExp(r'/api/v1/?$'), '');
}
