import 'package:get/get.dart';

import '../../domain/usecases/get_properties_usecase.dart';
import '../../features/favorites/controllers/favorites_controller.dart';
import '../../features/home/controllers/home_controller.dart';

/// Route-scoped binding for the home (main) screen.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => HomeController(
        Get.find<GetPropertiesUseCase>(),
        Get.find<FavoritesController>(),
      ),
    );
  }
}
