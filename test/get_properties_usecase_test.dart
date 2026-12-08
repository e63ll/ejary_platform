import 'package:flutter_test/flutter_test.dart';

import 'package:ejary_platform/domain/entities/property_entity.dart';
import 'package:ejary_platform/domain/repositories/property_repository.dart';
import 'package:ejary_platform/domain/usecases/get_properties_usecase.dart';

/// Fake repository for unit testing the use case in isolation.
class FakePropertyRepository implements PropertyRepository {
  @override
  Future<List<PropertyEntity>> getProperties() async => const [
        PropertyEntity(
          id: '1',
          title: 'Test Apartment',
          city: 'Riyadh',
          price: 1000,
          area: 100,
          beds: 2,
          baths: 1,
          type: PropertyType.apartment,
          imageUrl: '',
          description: '',
          ownerPhone: '',
        ),
      ];

  @override
  Future<PropertyEntity?> getPropertyById(String id) async => null;
}

void main() {
  test('GetPropertiesUseCase returns properties from the repository',
      () async {
    final useCase = GetPropertiesUseCase(FakePropertyRepository());

    final result = await useCase();

    expect(result.length, 1);
    expect(result.first.title, 'Test Apartment');
    expect(result.first.type, PropertyType.apartment);
  });
}
