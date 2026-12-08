import '../../../../core/error/exceptions.dart';
import '../../domain/entities/city.dart';

class CityModel {
  final String name;
  final String imageUrl;

  const CityModel({required this.name, required this.imageUrl});

  factory CityModel.fromJson(Map<String, dynamic> json, String baseUrl) {
    try {
      final name = json['name'];
      final rawImageUrl = json['imageUrl'];

      if (name is! String || name.isEmpty || rawImageUrl is! String) {
        throw ParsingException('Invalid or missing fields in city: $json');
      }

      final resolvedUrl = rawImageUrl.isEmpty
          ? ''
          : (rawImageUrl.startsWith('http')
                ? rawImageUrl
                : '$baseUrl${rawImageUrl.startsWith('/') ? '' : '/'}$rawImageUrl');

      return CityModel(name: name, imageUrl: resolvedUrl);
    } catch (e) {
      if (e is ParsingException) rethrow;
      throw ParsingException('Failed to parse CityModel: $e');
    }
  }

  City toEntity() => City(name: name, imageUrl: imageUrl);
}
