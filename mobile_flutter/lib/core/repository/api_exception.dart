import 'package:dio/dio.dart';

import '../constants/app_strings.dart';

/// Error with a translation key (or the API's own message) the UI can show.
class ApiException implements Exception {
  const ApiException(this.message, {this.status});

  final String message;
  final int? status;

  @override
  String toString() => message;
}

/// Runs an API call and turns any failure into an [ApiException].
Future<T> guard<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on ApiException {
    rethrow;
  } on DioException catch (e) {
    final status = e.response?.statusCode;
    if (status == null) throw const ApiException(AppStrings.errNetwork);
    if (status == 401) throw const ApiException(AppStrings.errInvalidLogin, status: 401);
    if (status == 409) throw const ApiException(AppStrings.errEmailTaken, status: 409);
    final data = e.response?.data;
    final m = data is Map ? data['message'] : null;
    throw ApiException(m is List ? m.join('\n') : (m?.toString() ?? AppStrings.errGeneric), status: status);
  } catch (_) {
    throw const ApiException(AppStrings.errGeneric);
  }
}
