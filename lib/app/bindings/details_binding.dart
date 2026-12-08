import 'package:get/get.dart';

import '../../domain/usecases/get_property_by_id_usecase.dart';
import '../../features/favorites/controllers/favorites_controller.dart';
import '../../features/home/controllers/details_controller.dart';

/// Route-scoped binding for the property details screen.
class DetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => DetailsController(
        Get.find<GetPropertyByIdUseCase>(),
        Get.find<FavoritesController>(),
      ),
    );
  }
}
