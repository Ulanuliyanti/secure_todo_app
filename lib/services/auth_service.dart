import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final _storage = const FlutterSecureStorage();
  static const _key = 'token';

  Future<void> saveToken() async {
    await _storage.write(key: _key, value: 'LOGIN_OK');
  }

  Future<bool> isLoggedIn() async {
    return await _storage.read(key: _key) != null;
  }

  Future<void> logout() async {
    await _storage.delete(key: _key);
  }
}
