import 'package:dio/dio.dart';

import '../env.dart';
import '../storage/token_storage.dart';

/// Dio client that adds the bearer token and unwraps API errors.
class ApiClient {
  ApiClient(this._tokens) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _tokens.read();
          if (token != null) options.headers['Authorization'] = 'Bearer $token';
          handler.next(options);
        },
      ),
    );
  }

  final TokenStorage _tokens;
  final dio = Dio(BaseOptions(
    baseUrl: Env.apiUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  /// Turns a DioException into a readable message from the API.
  static String messageOf(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map && data['message'] != null) {
        final m = data['message'];
        return m is List ? m.join(', ') : m.toString();
      }
      return error.message ?? 'Network error';
    }
    return error.toString();
  }
}
