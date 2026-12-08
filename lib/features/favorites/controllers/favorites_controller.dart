import 'package:get/get.dart';

import '../../../core/services/storage_service.dart';
import '../../../domain/entities/property_entity.dart';
import '../../../domain/usecases/get_properties_usecase.dart';

/// Favorites controller — holds favorite property IDs (persisted in
/// GetStorage) and resolves them to full [PropertyEntity] objects.
class FavoritesController extends GetxController {
  final GetPropertiesUseCase getPropertiesUseCase;
  final StorageService storage;

  FavoritesController(this.getPropertiesUseCase, this.storage);

  final RxList<PropertyEntity> favorites = <PropertyEntity>[].obs;
  final RxList<String> _favoriteIds = <String>[].obs;
  List<PropertyEntity> _allProperties = [];

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    _favoriteIds.assignAll(storage.favoriteIds);
    _allProperties = await getPropertiesUseCase();
    _refresh();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggle(PropertyEntity property) {
    if (_favoriteIds.contains(property.id)) {
      _favoriteIds.remove(property.id);
    } else {
      _favoriteIds.add(property.id);
    }
    storage.saveFavoriteIds(_favoriteIds.toList());
    _refresh();
  }

  void _refresh() {
    favorites.assignAll(
      _allProperties.where((p) => _favoriteIds.contains(p.id)).toList(),
    );
  }
}
