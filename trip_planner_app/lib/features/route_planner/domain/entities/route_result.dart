import 'flight_connection.dart';

class RouteResult {
  final List<FlightConnection> legs;
  final double totalPrice;

  const RouteResult({required this.legs, required this.totalPrice});

  int get stops => legs.isEmpty ? 0 : legs.length - 1;
}
