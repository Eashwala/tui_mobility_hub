import 'package:trip_planner_app/core/usecase/usecase.dart';

import '../entities/city.dart';

abstract interface class DestinationsRepository {
  Future<Result<List<City>>> getCities();
}
