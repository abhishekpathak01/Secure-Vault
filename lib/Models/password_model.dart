class PasswordModel {
  final String id;
  final String title;
  final String username;
  final String password;
  final String notes;

  PasswordModel({
    required this.id,
    required this.title,
    required this.username,
    required this.password,
    this.notes = "",
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'username': username,
      'password': password,
      'notes': notes,
    };
  }

  factory PasswordModel.fromMap(Map<String, dynamic> map) {
    return PasswordModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      username: map['username'] ?? '',
      password: map['password'] ?? '',
      notes: map['notes'] ?? '',
    );
  }

  PasswordModel copyWith({
    String? id,
    String? title,
    String? username,
    String? password,
    String? notes,
  }) {
    return PasswordModel(
      id: id ?? this.id,
      title: title ?? this.title,
      username: username ?? this.username,
      password: password ?? this.password,
      notes: notes ?? this.notes,
    );
  }
}
