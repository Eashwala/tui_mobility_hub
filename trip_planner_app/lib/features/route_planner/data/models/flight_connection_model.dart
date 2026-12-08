import '../../../../core/error/exceptions.dart';
import '../../domain/entities/coordinates.dart';
import '../../domain/entities/flight_connection.dart';

class FlightConnectionModel {
  final String departureCity;
  final String destinationCity;
  final double price;
  final double departureLatitude;
  final double departureLongitude;
  final double destinationLatitude;
  final double destinationLongitude;

  const FlightConnectionModel({
    required this.departureCity,
    required this.destinationCity,
    required this.price,
    required this.departureLatitude,
    required this.departureLongitude,
    required this.destinationLatitude,
    required this.destinationLongitude,
  });

  factory FlightConnectionModel.fromJson(Map<String, dynamic> json) {
    try {
      final departureCity = json['departureCity'];
      final destinationCity = json['destinationCity'];
      final price = json['price'];
      final departureLatitude = json['departureLatitude'];
      final departureLongitude = json['departureLongitude'];
      final destinationLatitude = json['destinationLatitude'];
      final destinationLongitude = json['destinationLongitude'];

      if (departureCity is! String ||
          departureCity.isEmpty ||
          destinationCity is! String ||
          destinationCity.isEmpty ||
          price is! num ||
          departureLatitude is! num ||
          departureLongitude is! num ||
          destinationLatitude is! num ||
          destinationLongitude is! num) {
        throw ParsingException(
          'Invalid or missing fields in connection: $json',
        );
      }

      return FlightConnectionModel(
        departureCity: departureCity,
        destinationCity: destinationCity,
        price: price.toDouble(),
        departureLatitude: departureLatitude.toDouble(),
        departureLongitude: departureLongitude.toDouble(),
        destinationLatitude: destinationLatitude.toDouble(),
        destinationLongitude: destinationLongitude.toDouble(),
      );
    } catch (e) {
      if (e is ParsingException) rethrow;
      throw ParsingException('Failed to parse FlightConnectionModel: $e');
    }
  }

  Map<String, dynamic> toJson() => {
    'departureCity': departureCity,
    'destinationCity': destinationCity,
    'price': price,
    'departureLatitude': departureLatitude,
    'departureLongitude': departureLongitude,
    'destinationLatitude': destinationLatitude,
    'destinationLongitude': destinationLongitude,
  };

  FlightConnection toEntity() => FlightConnection(
    from: departureCity,
    to: destinationCity,
    price: price,
    fromCoordinates: Coordinates(
      latitude: departureLatitude,
      longitude: departureLongitude,
    ),
    toCoordinates: Coordinates(
      latitude: destinationLatitude,
      longitude: destinationLongitude,
    ),
  );
}
