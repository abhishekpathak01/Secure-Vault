import 'package:shared_preferences/shared_preferences.dart';
import 'encryption_service.dart';

class MasterPasswordService {
  static final MasterPasswordService _instance =
  MasterPasswordService._internal();
  factory MasterPasswordService() => _instance;
  MasterPasswordService._internal();

  static const String _masterHashKey = 'master_password_hash';
  final EncryptionService _encryptionService = EncryptionService();

  Future<bool> hasMasterPassword() async {
    final prefs = await SharedPreferences.getInstance();
    final hash = prefs.getString(_masterHashKey);
    return hash != null && hash.isNotEmpty;
  }

  Future<bool> setMasterPassword(String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final salt = _encryptionService.generateSalt();
      final hash = _encryptionService.hashPassword(password, salt);
      return await prefs.setString(_masterHashKey, hash);
    } catch (e) {
      return false;
    }
  }

  Future<bool> verifyMasterPassword(String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedHash = prefs.getString(_masterHashKey);
      if (storedHash == null) return false;
      return _encryptionService.verifyPassword(password, storedHash);
    } catch (e) {
      return false;
    }
  }

  Future<bool> changeMasterPassword(
      String oldPassword,
      String newPassword,
      ) async {
    final isValid = await verifyMasterPassword(oldPassword);
    if (!isValid) return false;
    return setMasterPassword(newPassword);
  }

  Future<void> clearMasterPassword() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_masterHashKey);
  }
}
