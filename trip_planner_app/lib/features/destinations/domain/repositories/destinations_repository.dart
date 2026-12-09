import '../entities/city.dart';

abstract interface class DestinationsRepository {
  Future<List<City>> getCities();
}
