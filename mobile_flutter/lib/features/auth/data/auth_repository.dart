import '../../../core/network/api_client.dart';
import '../../../core/storage/token_storage.dart';

class AuthRepository {
  AuthRepository(this._api, this._tokens);
  final ApiClient _api;
  final TokenStorage _tokens;

  Future<void> login(String email, String password) async {
    final res = await _api.dio.post('/auth/login', data: {'email': email, 'password': password});
    await _tokens.save(res.data['accessToken'] as String);
  }

  Future<void> register(String fullName, String email, String password, String? phone) async {
    final res = await _api.dio.post('/auth/register', data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      if (phone != null && phone.isNotEmpty) 'phone': phone,
    });
    await _tokens.save(res.data['accessToken'] as String);
  }

  Future<Map<String, dynamic>> me() async => (await _api.dio.get('/auth/me')).data as Map<String, dynamic>;

  Future<void> logout() => _tokens.clear();
}
