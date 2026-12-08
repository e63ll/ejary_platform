import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/services/storage_service.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/exceptions/app_exception.dart';
import '../../../domain/usecases/login_usecase.dart';
import '../../../domain/usecases/register_usecase.dart';

/// Authentication controller — login, register, logout and session state.
/// The session (token + user) is persisted in GetStorage via [StorageService].
class AuthController extends GetxController {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final StorageService storage;

  AuthController(this.loginUseCase, this.registerUseCase, this.storage);

  final RxBool isLoading = false.obs;
  final Rxn<UserEntity> currentUser = Rxn<UserEntity>();

  @override
  void onInit() {
    super.onInit();
    final saved = storage.currentUser;
    if (saved != null) {
      currentUser.value = UserEntity(
        id: saved['id'] as String,
        name: saved['name'] as String,
        email: saved['email'] as String,
      );
    }
  }

  bool get isLoggedIn => storage.token != null;

  Future<bool> login(String email, String password) async {
    isLoading.value = true;
    try {
      final user = await loginUseCase(email.trim(), password);
      _saveSession(user);
      Get.snackbar(
        'loginSuccess'.tr,
        '${'welcome'.tr} ${user.name}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return true;
    } on AuthException catch (e) {
      Get.snackbar('error'.tr, e.code.tr, snackPosition: SnackPosition.BOTTOM);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    isLoading.value = true;
    try {
      await registerUseCase(name.trim(), email.trim(), password);
      Get.snackbar(
        'registerSuccess'.tr,
        'login'.tr,
        snackPosition: SnackPosition.BOTTOM,
      );
      return true;
    } on AuthException catch (e) {
      Get.snackbar('error'.tr, e.code.tr, snackPosition: SnackPosition.BOTTOM);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    storage.clearToken();
    storage.clearCurrentUser();
    currentUser.value = null;
    Get.offAllNamed(AppRoutes.login);
  }

  void _saveSession(UserEntity user) {
    storage.saveToken('token-${user.id}');
    storage.saveCurrentUser({
      'id': user.id,
      'name': user.name,
      'email': user.email,
    });
    currentUser.value = user;
  }
}
