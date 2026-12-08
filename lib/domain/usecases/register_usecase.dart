import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Use case: create a new account.
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<UserEntity> call(String name, String email, String password) =>
      repository.register(name, email, password);
}
