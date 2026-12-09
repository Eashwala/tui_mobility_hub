import '../../../../core/error/exceptions.dart';
import '../../domain/entities/coordinates.dart';
import '../../domain/entities/flight_connection.dart';

class FlightConnectionModel {
  final String from;
  final String to;
  final double price;
  final double fromLat;
  final double fromLong;
  final double toLat;
  final double toLong;

  const FlightConnectionModel({
    required this.from,
    required this.to,
    required this.price,
    required this.fromLat,
    required this.fromLong,
    required this.toLat,
    required this.toLong,
  });

  factory FlightConnectionModel.fromJson(Map<String, dynamic> json) {
    try {
      final from = json['from'] ?? json['departureCity'];
      final to = json['to'] ?? json['destinationCity'];
      final price = json['price'];

      if (from is! String ||
          from.isEmpty ||
          to is! String ||
          to.isEmpty ||
          price is! num) {
        throw ParsingException(
          'Missing or invalid from/to/price in connection: $json',
        );
      }

      final coordinates = json['coordinates'];
      final double fLat;
      final double fLong;
      final double tLat;
      final double tLong;

      if (coordinates is Map<String, dynamic>) {
        final fromCoords = coordinates['from'];
        final toCoords = coordinates['to'];

        if (fromCoords is! Map<String, dynamic> ||
            toCoords is! Map<String, dynamic>) {
          throw ParsingException(
            'Invalid nested coordinates in connection: $json',
          );
        }

        fLat = _readNumber(fromCoords, ['lat', 'latitude'], json);
        fLong = _readNumber(fromCoords, ['long', 'lng', 'longitude'], json);
        tLat = _readNumber(toCoords, ['lat', 'latitude'], json);
        tLong = _readNumber(toCoords, ['long', 'lng', 'longitude'], json);
      } else {
        // Fallback for flat coordinate datasets during evaluation
        fLat = _readNumber(json, ['departureLatitude', 'fromLat'], json);
        fLong = _readNumber(json, [
          'departureLongitude',
          'fromLong',
          'fromLng',
        ], json);
        tLat = _readNumber(json, ['destinationLatitude', 'toLat'], json);
        tLong = _readNumber(json, [
          'destinationLongitude',
          'toLong',
          'toLng',
        ], json);
      }

      return FlightConnectionModel(
        from: from,
        to: to,
        price: price.toDouble(),
        fromLat: fLat,
        fromLong: fLong,
        toLat: tLat,
        toLong: tLong,
      );
    } catch (e) {
      if (e is ParsingException) rethrow;
      throw ParsingException('Failed to parse FlightConnectionModel: $e');
    }
  }

  static double _readNumber(
    Map<String, dynamic> source,
    List<String> keys,
    Map<String, dynamic> rootPayload,
  ) {
    for (final key in keys) {
      final value = source[key];
      if (value is num) return value.toDouble();
    }
    throw ParsingException('Missing coordinate key $keys in: $rootPayload');
  }

  Map<String, dynamic> toJson() => {
    'from': from,
    'to': to,
    'price': price,
    'coordinates': {
      'from': {'lat': fromLat, 'long': fromLong},
      'to': {'lat': toLat, 'long': toLong},
    },
  };

  FlightConnection toEntity() => FlightConnection(
    from: from,
    to: to,
    price: price,
    fromCoordinates: Coordinates(latitude: fromLat, longitude: fromLong),
    toCoordinates: Coordinates(latitude: toLat, longitude: toLong),
  );
}
