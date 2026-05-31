import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import '../models/user_model.dart';

class SessionService {
  static final EncryptedSharedPreferences _storage = EncryptedSharedPreferences();

  static Future<void> saveUser(UserModel user) async {
    await _storage.setString('user_id', user.userId.toString());
    await _storage.setString('full_name', user.fullName);
    await _storage.setString('email', user.email);
    await _storage.setString('role', user.role);
  }

  static Future<void> clear() async {
    await _storage.remove('user_id');
    await _storage.remove('full_name');
    await _storage.remove('email');
    await _storage.remove('role');
  }
}
