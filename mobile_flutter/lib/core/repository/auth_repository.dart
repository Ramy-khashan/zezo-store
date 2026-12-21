import 'api_client.dart';
import 'api_exception.dart';
import 'models/order_models.dart';
import 'token_storage.dart';

class AuthRepository {
  AuthRepository(this._api, this._tokens);
  final ApiClient _api;
  final TokenStorage _tokens;

  bool get isSignedIn => _tokens.hasToken;

  Future<void> login(String email, String password) => guard(() async {
        final res = await _api.dio.post('/auth/login', data: {'email': email, 'password': password});
        await _tokens.save(res.data['accessToken'] as String);
      });

  Future<void> register({required String fullName, required String email, required String password, String? phone}) => guard(() async {
        final res = await _api.dio.post('/auth/register', data: {
          'fullName': fullName,
          'email': email,
          'password': password,
          if (phone != null && phone.isNotEmpty) 'phone': phone,
        });
        await _tokens.save(res.data['accessToken'] as String);
      });

  Future<UserProfile> me() => guard(() async => UserProfile.fromJson((await _api.dio.get('/auth/me')).data));

  Future<void> logout() => _tokens.clear();
}
