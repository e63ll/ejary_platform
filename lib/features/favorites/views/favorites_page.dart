import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../widgets/property_card.dart';
import '../controllers/favorites_controller.dart';

/// Favorites screen — lists the properties the user marked as favorite.
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Get.find<FavoritesController>();

    return Scaffold(
      appBar: AppBar(title: Text('favorites'.tr)),
      body: Obx(() {
        if (favorites.favorites.isEmpty) {
          return Center(child: Text('noFavorites'.tr));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: favorites.favorites.length,
          itemBuilder: (context, index) {
            final property = favorites.favorites[index];
            return PropertyCard(
              property: property,
              isFavorite: true,
              onTap: () => Get.toNamed(
                AppRoutes.details,
                arguments: property.id,
              ),
              onFavoriteToggle: () => favorites.toggle(property),
            );
          },
        );
      }),
    );
  }
}
