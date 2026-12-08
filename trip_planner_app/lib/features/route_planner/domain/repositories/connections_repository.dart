import 'package:trip_planner_app/core/usecase/usecase.dart';

import '../entities/flight_connection.dart';

abstract interface class ConnectionsRepository {
  Future<Result<List<FlightConnection>>> getConnections();
}
