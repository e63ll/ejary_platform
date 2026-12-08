import '../entities/user_entity.dart';

/// Contract for authentication data operations (domain layer).
abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);

  Future<UserEntity> register(String name, String email, String password);
}
