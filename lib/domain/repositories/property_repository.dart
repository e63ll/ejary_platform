import '../entities/property_entity.dart';

/// Contract for property data operations (domain layer).
abstract class PropertyRepository {
  Future<List<PropertyEntity>> getProperties();

  Future<PropertyEntity?> getPropertyById(String id);
}
