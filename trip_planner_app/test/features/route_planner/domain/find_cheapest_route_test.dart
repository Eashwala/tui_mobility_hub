import 'package:flutter_test/flutter_test.dart';

import '../../../../lib/features/route_planner/domain/entities/coordinates.dart';
import '../../../../lib/features/route_planner/domain/entities/flight_connection.dart';
import '../../../../lib/features/route_planner/domain/usecases/find_cheapest_route.dart';

void main() {
  const useCase = FindCheapestRoute();
  const c = Coordinates(latitude: 0, longitude: 0);

  final connections = [
    const FlightConnection(
      from: 'London',
      to: 'Tokyo',
      price: 900,
      fromCoordinates: c,
      toCoordinates: c,
    ),
    const FlightConnection(
      from: 'London',
      to: 'Frankfurt',
      price: 120,
      fromCoordinates: c,
      toCoordinates: c,
    ),
    const FlightConnection(
      from: 'Frankfurt',
      to: 'Tokyo',
      price: 550,
      fromCoordinates: c,
      toCoordinates: c,
    ),
    const FlightConnection(
      from: 'Tokyo',
      to: 'Sydney',
      price: 400,
      fromCoordinates: c,
      toCoordinates: c,
    ),
    const FlightConnection(
      from: 'Tokyo',
      to: 'London',
      price: 850,
      fromCoordinates: c,
      toCoordinates: c,
    ), // cycle
    const FlightConnection(
      from: 'Berlin',
      to: 'Paris',
      price: 80,
      fromCoordinates: c,
      toCoordinates: c,
    ),
  ];

  test('picks multi-leg route when cheaper than direct connection', () {
    final result = useCase(
      FindRouteParams(
        connections: connections,
        departure: 'London',
        destination: 'Tokyo',
      ),
    );

    expect(result, isNotNull);
    expect(result!.totalPrice, 670.0);
    expect(result.stops, 1);
    expect(result.legs.map((l) => '${l.from}->${l.to}'), [
      'London->Frankfurt',
      'Frankfurt->Tokyo',
    ]);
  });

  test('finds multi-hop route when no direct connection exists', () {
    final result = useCase(
      FindRouteParams(
        connections: connections,
        departure: 'London',
        destination: 'Sydney',
      ),
    );

    expect(result, isNotNull);
    expect(result!.totalPrice, 1070.0);
    expect(result.legs.length, 3);
  });

  test('returns null when no route exists between disconnected components', () {
    final result = useCase(
      FindRouteParams(
        connections: connections,
        departure: 'London',
        destination: 'Paris',
      ),
    );

    expect(result, isNull);
  });

  test('returns null when departure equals destination', () {
    final result = useCase(
      FindRouteParams(
        connections: connections,
        departure: 'London',
        destination: 'London',
      ),
    );

    expect(result, isNull);
  });
}
