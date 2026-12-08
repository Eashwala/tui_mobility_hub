import 'package:trip_planner_app/core/usecase/usecase.dart';

import '../entities/city.dart';
import '../repositories/destinations_repository.dart';

class GetCities implements UseCase<List<City>, NoParams> {
  final DestinationsRepository repository;
  const GetCities(this.repository);

  @override
  Future<Result<List<City>>> call([NoParams params = const NoParams()]) {
    return repository.getCities();
  }
}
