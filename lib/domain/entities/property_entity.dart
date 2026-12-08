/// Property type categories.
enum PropertyType { apartment, villa, studio }

/// Domain entity representing a rentable property.
class PropertyEntity {
  final String id;
  final String title;
  final String city;

  /// Monthly rent price.
  final double price;

  /// Area in square meters.
  final double area;

  final int beds;
  final int baths;
  final PropertyType type;
  final String imageUrl;
  final String description;
  final String ownerPhone;

  const PropertyEntity({
    required this.id,
    required this.title,
    required this.city,
    required this.price,
    required this.area,
    required this.beds,
    required this.baths,
    required this.type,
    required this.imageUrl,
    required this.description,
    required this.ownerPhone,
  });
}
