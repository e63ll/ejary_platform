import 'package:get/get.dart';

import '../../../domain/entities/property_entity.dart';
import '../../../domain/usecases/get_property_by_id_usecase.dart';
import '../../favorites/controllers/favorites_controller.dart';

/// Details controller — loads a single property by the ID passed via
/// `Get.arguments` and handles the favorite toggle.
class DetailsController extends GetxController {
  final GetPropertyByIdUseCase getPropertyByIdUseCase;
  final FavoritesController favoritesController;

  DetailsController(this.getPropertyByIdUseCase, this.favoritesController);

  final Rxn<PropertyEntity> property = Rxn<PropertyEntity>();
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    final id = Get.arguments as String?;
    if (id != null) loadProperty(id);
  }

  Future<void> loadProperty(String id) async {
    isLoading.value = true;
    property.value = await getPropertyByIdUseCase(id);
    isLoading.value = false;
  }

  void toggleFavorite() {
    final current = property.value;
    if (current != null) favoritesController.toggle(current);
  }
}
