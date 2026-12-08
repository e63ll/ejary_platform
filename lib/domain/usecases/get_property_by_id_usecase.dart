import '../entities/property_entity.dart';
import '../repositories/property_repository.dart';

/// Use case: fetch a single property by its ID.
class GetPropertyByIdUseCase {
  final PropertyRepository repository;

  GetPropertyByIdUseCase(this.repository);

  Future<PropertyEntity?> call(String id) => repository.getPropertyById(id);
}
