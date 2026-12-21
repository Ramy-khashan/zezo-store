import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/storage_key.dart';

/// Access token in the keychain / keystore, cached in memory after [load].
class TokenStorage {
  final _storage = const FlutterSecureStorage();
  String? _token;

  String? get token => _token;
  bool get hasToken => _token != null;

  Future<void> load() async => _token = await _storage.read(key: StorageKeys.accessToken);

  Future<void> save(String token) async {
    _token = token;
    await _storage.write(key: StorageKeys.accessToken, value: token);
  }

  Future<void> clear() async {
    _token = null;
    await _storage.delete(key: StorageKeys.accessToken);
  }
}
