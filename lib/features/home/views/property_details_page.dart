import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/formatters.dart';
import '../../favorites/controllers/favorites_controller.dart';
import '../controllers/details_controller.dart';

/// Property details screen — full info, favorite toggle and booking actions.
class PropertyDetailsPage extends StatelessWidget {
  const PropertyDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetailsController>();
    final favorites = Get.find<FavoritesController>();

    return Scaffold(
      appBar: AppBar(title: Text('details'.tr)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final property = controller.property.value;
        if (property == null) {
          return Center(child: Text('noResults'.tr));
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.network(
                property.imageUrl,
                height: 260,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 260,
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Icon(Icons.apartment, size: 80),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            property.title,
                            style:
                                Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        Obx(
                          () => IconButton(
                            icon: Icon(
                              favorites.isFavorite(property.id)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: favorites.isFavorite(property.id)
                                  ? Colors.red
                                  : null,
                            ),
                            onPressed: controller.toggleFavorite,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 18),
                        const SizedBox(width: 4),
                        Text(property.city),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${Formatters.price(property.price)} ${'perMonth'.tr}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _Spec(icon: Icons.bed, value: '${property.beds}'),
                        _Spec(icon: Icons.bathtub, value: '${property.baths}'),
                        _Spec(
                          icon: Icons.square_foot,
                          value: property.area.toStringAsFixed(0),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'description'.tr,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(property.description),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.person, size: 18),
                        const SizedBox(width: 4),
                        Text('${'owner'.tr}: ${property.ownerPhone}'),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => Get.snackbar(
                              'bookingSuccess'.tr,
                              property.title,
                              snackPosition: SnackPosition.BOTTOM,
                            ),
                            child: Text('bookNow'.tr),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Get.snackbar(
                              'callOwner'.tr,
                              property.ownerPhone,
                              snackPosition: SnackPosition.BOTTOM,
                            ),
                            child: Text('callOwner'.tr),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

/// Small spec item (icon + value).
class _Spec extends StatelessWidget {
  final IconData icon;
  final String value;

  const _Spec({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon),
        const SizedBox(height: 4),
        Text(value),
      ],
    );
  }
}
