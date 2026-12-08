import 'package:flutter_test/flutter_test.dart';
import 'package:trip_planner_app/core/error/exceptions.dart';

import '../../../../lib/features/route_planner/data/models/flight_connection_model.dart';
import '../../../../lib/features/route_planner/domain/entities/coordinates.dart';

void main() {
  test('parses valid connection JSON into FlightConnection entity', () {
    final json = {
      'from': 'London',
      'to': 'Amsterdam',
      'price': 95.5,
      'coordinates': {
        'from': {'lat': 51.5074, 'lng': -0.1278},
        'to': {'lat': 52.3676, 'lng': 4.9041},
      },
    };

    final entity = FlightConnectionModel.fromJson(json).toEntity();

    expect(entity.from, 'London');
    expect(entity.to, 'Amsterdam');
    expect(entity.price, 95.5);
    expect(
      entity.fromCoordinates,
      const Coordinates(latitude: 51.5074, longitude: -0.1278),
    );
    expect(
      entity.toCoordinates,
      const Coordinates(latitude: 52.3676, longitude: 4.9041),
    );
  });

  test('throws ParsingException on malformed payload', () {
    expect(
      () => FlightConnectionModel.fromJson({'from': 'London'}),
      throwsA(isA<ParsingException>()),
    );
  });
}
