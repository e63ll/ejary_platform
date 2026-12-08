import '../../domain/entities/user_entity.dart';

/// Data-layer model extending the domain entity with JSON (de)serialization.
class UserModel extends UserEntity {
  /// Plain text only because the backend is simulated locally.
  final String password;

  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'password': password,
      };
}
