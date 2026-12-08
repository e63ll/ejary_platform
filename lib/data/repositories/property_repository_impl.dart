import '../../domain/entities/property_entity.dart';
import '../../domain/repositories/property_repository.dart';
import '../datasources/property_remote_datasource.dart';

/// Data-layer implementation of [PropertyRepository].
class PropertyRepositoryImpl implements PropertyRepository {
  final PropertyRemoteDataSource dataSource;

  PropertyRepositoryImpl(this.dataSource);

  @override
  Future<List<PropertyEntity>> getProperties() => dataSource.fetchProperties();

  @override
  Future<PropertyEntity?> getPropertyById(String id) =>
      dataSource.fetchPropertyById(id);
}
