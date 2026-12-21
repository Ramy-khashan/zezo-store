import 'package:dio/dio.dart';

import 'env.dart';
import 'token_storage.dart';

/// Dio client that adds the bearer token.
class ApiClient {
  ApiClient(this._tokens) {
    dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      final token = _tokens.token;
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
      handler.next(options);
    }));
  }

  final TokenStorage _tokens;
  final dio = Dio(BaseOptions(
    baseUrl: Env.apiUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));
}
