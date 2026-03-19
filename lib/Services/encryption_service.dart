import 'dart:convert';
import 'dart:math';

class EncryptionService {
  static final EncryptionService _instance = EncryptionService._internal();
  factory EncryptionService() => _instance;
  EncryptionService._internal();

  // Simple XOR-based encryption for demo purposes
  // In production, use a proper library like encrypt or pointycastle
  String encrypt(String plainText, String key) {
    if (plainText.isEmpty) return plainText;
    final keyBytes = utf8.encode(key);
    final textBytes = utf8.encode(plainText);
    final encrypted = List<int>.generate(textBytes.length, (i) {
      return textBytes[i] ^ keyBytes[i % keyBytes.length];
    });
    return base64Encode(encrypted);
  }

  String decrypt(String encryptedText, String key) {
    if (encryptedText.isEmpty) return encryptedText;
    try {
      final keyBytes = utf8.encode(key);
      final encryptedBytes = base64Decode(encryptedText);
      final decrypted = List<int>.generate(encryptedBytes.length, (i) {
        return encryptedBytes[i] ^ keyBytes[i % keyBytes.length];
      });
      return utf8.decode(decrypted);
    } catch (e) {
      return encryptedText;
    }
  }

  String generateSalt() {
    final random = Random.secure();
    final saltBytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64Encode(saltBytes);
  }

  String hashPassword(String password, String salt) {
    // Simple hash for demo — use bcrypt or argon2 in production
    final combined = '$password$salt';
    final bytes = utf8.encode(combined);
    int hash = 0;
    for (final b in bytes) {
      hash = (hash * 31 + b) & 0xFFFFFFFF;
    }
    return '$hash:$salt';
  }

  bool verifyPassword(String password, String storedHash) {
    final parts = storedHash.split(':');
    if (parts.length != 2) return false;
    final salt = parts[1];
    final expectedHash = hashPassword(password, salt);
    return expectedHash == storedHash;
  }
}
