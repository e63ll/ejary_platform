import '../entities/property_entity.dart';
import '../repositories/property_repository.dart';

/// Use case: fetch all available properties.
class GetPropertiesUseCase {
  final PropertyRepository repository;

  GetPropertiesUseCase(this.repository);

  Future<List<PropertyEntity>> call() => repository.getProperties();
}
