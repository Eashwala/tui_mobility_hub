import '../../domain/entities/city.dart';
import '../../domain/repositories/destinations_repository.dart';

import '../datasources/destinations_remote_datasource.dart';

class DestinationsRepositoryImpl implements DestinationsRepository {
  final DestinationsRemoteDataSource remoteDataSource;

  DestinationsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<City>> getCities() async {
    try {
      final destinations = await remoteDataSource.fetchCities();

      return destinations;
    } catch (e) {
      rethrow;
    }
  }
}
