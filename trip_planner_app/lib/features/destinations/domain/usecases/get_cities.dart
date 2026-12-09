import '../entities/city.dart';
import '../repositories/destinations_repository.dart';

class GetCities {
  final DestinationsRepository repository;

  GetCities(this.repository);

  Future<List<City>> call() async {
    return await repository.getCities();
  }
}
