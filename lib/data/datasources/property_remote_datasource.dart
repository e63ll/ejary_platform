import '../models/property_model.dart';

/// Contract for property data fetching.
abstract class PropertyRemoteDataSource {
  Future<List<PropertyModel>> fetchProperties();

  Future<PropertyModel?> fetchPropertyById(String id);
}

/// Simulated remote data source (in-memory seed + network delay).
class PropertyRemoteDataSourceImpl implements PropertyRemoteDataSource {
  static const List<Map<String, dynamic>> _seed = [
    {
      'id': '1',
      'title': 'Luxury Apartment in Al Olaya',
      'city': 'Riyadh',
      'price': 4500,
      'area': 120,
      'beds': 3,
      'baths': 2,
      'type': 'apartment',
      'imageUrl': 'https://picsum.photos/seed/ejary1/600/400',
      'description':
          'Bright and spacious apartment in the heart of Al Olaya, steps away from malls, restaurants and the metro station. Fully furnished with modern appliances.',
      'ownerPhone': '0551234567',
    },
    {
      'id': '2',
      'title': 'Modern Villa in Al Nakheel',
      'city': 'Riyadh',
      'price': 12000,
      'area': 450,
      'beds': 6,
      'baths': 5,
      'type': 'villa',
      'imageUrl': 'https://picsum.photos/seed/ejary2/600/400',
      'description':
          'Contemporary villa with a private garden and swimming pool in the quiet Al Nakheel district. Ideal for large families.',
      'ownerPhone': '0552345678',
    },
    {
      'id': '3',
      'title': 'Cozy Studio in Al Malaz',
      'city': 'Riyadh',
      'price': 1800,
      'area': 45,
      'beds': 1,
      'baths': 1,
      'type': 'studio',
      'imageUrl': 'https://picsum.photos/seed/ejary3/600/400',
      'description':
          'Compact studio perfect for singles or students. Includes kitchenette, wardrobe and fast internet. Walking distance to public transport.',
      'ownerPhone': '0553456789',
    },
    {
      'id': '4',
      'title': 'Family Apartment in Al Rawdah',
      'city': 'Riyadh',
      'price': 3800,
      'area': 140,
      'beds': 4,
      'baths': 3,
      'type': 'apartment',
      'imageUrl': 'https://picsum.photos/seed/ejary4/600/400',
      'description':
          'Family-friendly apartment near international schools and parks. Two living rooms, balcony and covered parking.',
      'ownerPhone': '0554567890',
    },
    {
      'id': '5',
      'title': 'Penthouse on King Fahd Road',
      'city': 'Riyadh',
      'price': 15000,
      'area': 300,
      'beds': 4,
      'baths': 4,
      'type': 'apartment',
      'imageUrl': 'https://picsum.photos/seed/ejary5/600/400',
      'description':
          'Top-floor penthouse with panoramic city views, private terrace and 24/7 concierge service in a luxury tower.',
      'ownerPhone': '0555678901',
    },
    {
      'id': '6',
      'title': 'Duplex Villa in Hittin',
      'city': 'Riyadh',
      'price': 9500,
      'area': 380,
      'beds': 5,
      'baths': 4,
      'type': 'villa',
      'imageUrl': 'https://picsum.photos/seed/ejary6/600/400',
      'description':
          'Elegant duplex villa in the upscale Hittin neighborhood. Maid room, driver room and a large landscaped backyard.',
      'ownerPhone': '0556789012',
    },
    {
      'id': '7',
      'title': 'Studio near the University',
      'city': 'Riyadh',
      'price': 1500,
      'area': 40,
      'beds': 1,
      'baths': 1,
      'type': 'studio',
      'imageUrl': 'https://picsum.photos/seed/ejary7/600/400',
      'description':
          'Affordable studio a five-minute walk from the university campus. Furnished, with study desk and shared laundry facilities.',
      'ownerPhone': '0557890123',
    },
    {
      'id': '8',
      'title': 'Apartment in Al Hamra',
      'city': 'Jeddah',
      'price': 3200,
      'area': 110,
      'beds': 3,
      'baths': 2,
      'type': 'apartment',
      'imageUrl': 'https://picsum.photos/seed/ejary8/600/400',
      'description':
          'Sea-view apartment in Al Hamra, Jeddah. Close to the corniche, cafes and shopping centers. Gym and pool in the building.',
      'ownerPhone': '0558901234',
    },
    {
      'id': '9',
      'title': 'Villa in Al Yasmin',
      'city': 'Riyadh',
      'price': 11000,
      'area': 420,
      'beds': 6,
      'baths': 6,
      'type': 'villa',
      'imageUrl': 'https://picsum.photos/seed/ejary9/600/400',
      'description':
          'Newly built villa in Al Yasmin with smart-home system, cinema room and a spacious majlis. Premium finishes throughout.',
      'ownerPhone': '0559012345',
    },
    {
      'id': '10',
      'title': 'Office Studio in Al Olaya',
      'city': 'Riyadh',
      'price': 2500,
      'area': 60,
      'beds': 1,
      'baths': 1,
      'type': 'studio',
      'imageUrl': 'https://picsum.photos/seed/ejary10/600/400',
      'description':
          'Versatile studio suitable as a small office or living space in the business district of Al Olaya. Reception and meeting room available.',
      'ownerPhone': '0550123456',
    },
  ];

  @override
  Future<List<PropertyModel>> fetchProperties() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _seed.map(PropertyModel.fromJson).toList();
  }

  @override
  Future<PropertyModel?> fetchPropertyById(String id) async {
    final all = await fetchProperties();
    for (final property in all) {
      if (property.id == id) return property;
    }
    return null;
  }
}
