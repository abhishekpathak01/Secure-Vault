import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/password_model.dart';
import 'encryption_service.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const String _passwordsKey = 'vault_passwords';
  final EncryptionService _encryptionService = EncryptionService();
  String _encryptionKey = 'default_key'; // Set after master password login

  void setEncryptionKey(String masterPassword) {
    _encryptionKey = masterPassword;
  }

  Future<List<PasswordModel>> loadPasswords() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_passwordsKey);
      if (jsonString == null || jsonString.isEmpty) return [];
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((map) {
        final model = PasswordModel.fromMap(Map<String, dynamic>.from(map));
        // Decrypt password field
        final decryptedPassword = _encryptionService.decrypt(
          model.password,
          _encryptionKey,
        );
        return model.copyWith(password: decryptedPassword);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> savePasswords(List<PasswordModel> passwords) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encryptedList = passwords.map((model) {
        // Encrypt password field before saving
        final encryptedPassword = _encryptionService.encrypt(
          model.password,
          _encryptionKey,
        );
        return model.copyWith(password: encryptedPassword).toMap();
      }).toList();

      final jsonString = jsonEncode(encryptedList);
      return await prefs.setString(_passwordsKey, jsonString);
    } catch (e) {
      return false;
    }
  }

  Future<bool> addPassword(PasswordModel password) async {
    final passwords = await loadPasswords();
    passwords.add(password);
    return savePasswords(passwords);
  }

  Future<bool> deletePassword(String id) async {
    final passwords = await loadPasswords();
    passwords.removeWhere((p) => p.id == id);
    return savePasswords(passwords);
  }

  Future<bool> updatePassword(PasswordModel updated) async {
    final passwords = await loadPasswords();
    final index = passwords.indexWhere((p) => p.id == updated.id);
    if (index != -1) {
      passwords[index] = updated;
      return savePasswords(passwords);
    }
    return false;
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_passwordsKey);
  }
}
