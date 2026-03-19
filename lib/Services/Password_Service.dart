import '../models/password_model.dart';

class PasswordService {

  static List<PasswordModel> passwords = [];

  static void addPassword(PasswordModel password) {
    passwords.add(password);
  }

  static void deletePassword(int index) {
    passwords.removeAt(index);
  }

}