import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../domain/entities/property_entity.dart';
import '../../../widgets/property_card.dart';
import '../../favorites/controllers/favorites_controller.dart';
import '../controllers/home_controller.dart';

/// Home screen — search field, type filter chips and the property list.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final favorites = Get.find<FavoritesController>();

    return Scaffold(
      appBar: AppBar(title: Text('appName'.tr)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'searchHint'.tr,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: controller.onSearchChanged,
            ),
          ),
          Obx(
            () => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _TypeChip(
                    label: 'all'.tr,
                    selected: controller.selectedType.value == null,
                    onTap: () => controller.onTypeSelected(null),
                  ),
                  _TypeChip(
                    label: 'apartment'.tr,
                    selected:
                        controller.selectedType.value == PropertyType.apartment,
                    onTap: () =>
                        controller.onTypeSelected(PropertyType.apartment),
                  ),
                  _TypeChip(
                    label: 'villa'.tr,
                    selected:
                        controller.selectedType.value == PropertyType.villa,
                    onTap: () => controller.onTypeSelected(PropertyType.villa),
                  ),
                  _TypeChip(
                    label: 'studio'.tr,
                    selected:
                        controller.selectedType.value == PropertyType.studio,
                    onTap: () =>
                        controller.onTypeSelected(PropertyType.studio),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.filteredProperties.isEmpty) {
                return Center(child: Text('noResults'.tr));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredProperties.length,
                itemBuilder: (context, index) {
                  final property = controller.filteredProperties[index];
                  return Obx(
                    () => PropertyCard(
                      property: property,
                      isFavorite: favorites.isFavorite(property.id),
                      onTap: () => Get.toNamed(
                        AppRoutes.details,
                        arguments: property.id,
                      ),
                      onFavoriteToggle: () =>
                          controller.toggleFavorite(property),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// Small filter chip for property types.
class _TypeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TypeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
