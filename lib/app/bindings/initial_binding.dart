import 'package:get/get.dart';

import '../../core/services/storage_service.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/property_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/property_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/property_repository.dart';
import '../../domain/usecases/get_properties_usecase.dart';
import '../../domain/usecases/get_property_by_id_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../features/auth/controllers/auth_controller.dart';
import '../../features/favorites/controllers/favorites_controller.dart';
import '../../features/settings/controllers/settings_controller.dart';

/// Global binding — registers app-scoped dependencies once at startup:
/// storage, data sources, repositories, use cases and global controllers.
class InitialBinding extends Bindings {
  final StorageService storage;

  InitialBinding(this.storage);

  @override
  void dependencies() {
    // Core
    Get.put<StorageService>(storage, permanent: true);

    // Data sources
    Get.put<PropertyRemoteDataSource>(PropertyRemoteDataSourceImpl());
    Get.put<AuthRemoteDataSource>(AuthRemoteDataSourceImpl(storage));

    // Repositories
    Get.put<PropertyRepository>(
      PropertyRepositoryImpl(Get.find<PropertyRemoteDataSource>()),
    );
    Get.put<AuthRepository>(
      AuthRepositoryImpl(Get.find<AuthRemoteDataSource>()),
    );

    // Use cases
    Get.put(GetPropertiesUseCase(Get.find<PropertyRepository>()));
    Get.put(GetPropertyByIdUseCase(Get.find<PropertyRepository>()));
    Get.put(LoginUseCase(Get.find<AuthRepository>()));
    Get.put(RegisterUseCase(Get.find<AuthRepository>()));

    // App-scoped controllers (live for the whole app lifetime)
    Get.put(
      AuthController(
        Get.find<LoginUseCase>(),
        Get.find<RegisterUseCase>(),
        storage,
      ),
      permanent: true,
    );
    Get.put(
      FavoritesController(Get.find<GetPropertiesUseCase>(), storage),
      permanent: true,
    );
    Get.put(SettingsController(storage), permanent: true);
  }
}
