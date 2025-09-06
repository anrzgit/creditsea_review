import 'dart:convert';

class User {
  final String id;
  final String phoneNumber;
  final String name;
  final String email;
  final String token;
  final String password;
  User({
    required this.id,
    required this.phoneNumber,
    required this.name,
    required this.email,
    required this.token,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'phoneNumber': phoneNumber,
      'name': name,
      'email': email,
      'token': token,
      'password': password,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['_id'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      token: map['token'] ?? '',
      password: map['password'] ?? '',
    );
  }

  String toJson() => jsonEncode(toMap());

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      token: json['token'] ?? '',
      password: json['password'] ?? '',
    );
  }

  @override
  String toString() {
    return 'User(id: $id, phoneNumber: $phoneNumber, name: $name, email: $email, token: $token, password: $password)';
  }
}
