import 'package:get/get.dart';

import '../../../domain/entities/property_entity.dart';
import '../../../domain/usecases/get_properties_usecase.dart';
import '../../favorites/controllers/favorites_controller.dart';

/// Home controller — loads properties and applies search/type filters.
class HomeController extends GetxController {
  final GetPropertiesUseCase getPropertiesUseCase;
  final FavoritesController favoritesController;

  HomeController(this.getPropertiesUseCase, this.favoritesController);

  final RxList<PropertyEntity> properties = <PropertyEntity>[].obs;
  final RxList<PropertyEntity> filteredProperties = <PropertyEntity>[].obs;
  final RxBool isLoading = true.obs;
  final RxString searchQuery = ''.obs;
  final Rx<PropertyType?> selectedType = Rx<PropertyType?>(null);

  @override
  void onInit() {
    super.onInit();
    loadProperties();
  }

  Future<void> loadProperties() async {
    isLoading.value = true;
    try {
      properties.assignAll(await getPropertiesUseCase());
      _applyFilters();
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) {
    searchQuery.value = value;
    _applyFilters();
  }

  void onTypeSelected(PropertyType? type) {
    selectedType.value = type;
    _applyFilters();
  }

  void toggleFavorite(PropertyEntity property) {
    favoritesController.toggle(property);
  }

  void _applyFilters() {
    final query = searchQuery.value.trim().toLowerCase();
    filteredProperties.assignAll(
      properties.where((property) {
        final matchesType =
            selectedType.value == null || property.type == selectedType.value;
        final matchesQuery = query.isEmpty ||
            property.title.toLowerCase().contains(query) ||
            property.city.toLowerCase().contains(query);
        return matchesType && matchesQuery;
      }).toList(),
    );
  }
}
