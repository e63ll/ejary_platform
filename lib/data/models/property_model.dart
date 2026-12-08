import '../../domain/entities/property_entity.dart';

/// Data-layer model extending the domain entity with JSON (de)serialization.
class PropertyModel extends PropertyEntity {
  const PropertyModel({
    required super.id,
    required super.title,
    required super.city,
    required super.price,
    required super.area,
    required super.beds,
    required super.baths,
    required super.type,
    required super.imageUrl,
    required super.description,
    required super.ownerPhone,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as String,
      title: json['title'] as String,
      city: json['city'] as String,
      price: (json['price'] as num).toDouble(),
      area: (json['area'] as num).toDouble(),
      beds: json['beds'] as int,
      baths: json['baths'] as int,
      type: PropertyType.values.byName(json['type'] as String),
      imageUrl: json['imageUrl'] as String,
      description: json['description'] as String,
      ownerPhone: json['ownerPhone'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'city': city,
        'price': price,
        'area': area,
        'beds': beds,
        'baths': baths,
        'type': type.name,
        'imageUrl': imageUrl,
        'description': description,
        'ownerPhone': ownerPhone,
      };
}
