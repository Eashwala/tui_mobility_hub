import 'coordinates.dart';

class FlightConnection {
  final String from;
  final String to;
  final double price;
  final Coordinates fromCoordinates;
  final Coordinates toCoordinates;

  const FlightConnection({
    required this.from,
    required this.to,
    required this.price,
    required this.fromCoordinates,
    required this.toCoordinates,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FlightConnection &&
          from == other.from &&
          to == other.to &&
          price == other.price &&
          fromCoordinates == other.fromCoordinates &&
          toCoordinates == other.toCoordinates;

  @override
  int get hashCode =>
      Object.hash(from, to, price, fromCoordinates, toCoordinates);
}
