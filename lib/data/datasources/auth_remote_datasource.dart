import '../../core/services/storage_service.dart';
import '../../domain/exceptions/app_exception.dart';
import '../models/user_model.dart';

/// Contract for authentication data operations.
abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);

  Future<UserModel> register(String name, String email, String password);
}

/// Simulated auth backend: registered users are persisted in GetStorage,
/// plus a built-in demo account (demo@ejary.com / 123456).
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final StorageService _storage;

  AuthRemoteDataSourceImpl(this._storage);

  static const Map<String, dynamic> _demoUser = {
    'id': 'demo-1',
    'name': 'Demo User',
    'email': 'demo@ejary.com',
    'password': '123456',
  };

  List<Map<String, dynamic>> get _allUsers => [
        _demoUser,
        ..._storage.registeredUsers,
      ];

  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    for (final user in _allUsers) {
      if (user['email'] == email && user['password'] == password) {
        return UserModel.fromJson(user);
      }
    }
    throw const AuthException('invalidCredentials');
  }

  @override
  Future<UserModel> register(
    String name,
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    for (final user in _allUsers) {
      if (user['email'] == email) {
        throw const AuthException('emailExists');
      }
    }
    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      password: password,
    );
    final users = _storage.registeredUsers..add(newUser.toJson());
    _storage.saveRegisteredUsers(users);
    return newUser;
  }
}
