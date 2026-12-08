import 'package:trip_planner_app/core/usecase/usecase.dart';

import '../entities/flight_connection.dart';
import '../repositories/connections_repository.dart';

class GetConnections implements UseCase<List<FlightConnection>, NoParams> {
  final ConnectionsRepository repository;

  const GetConnections(this.repository);

  @override
  Future<Result<List<FlightConnection>>> call([
    NoParams params = const NoParams(),
  ]) {
    return repository.getConnections();
  }
}
