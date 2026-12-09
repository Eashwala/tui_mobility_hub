import 'package:trip_planner_app/core/api_client/dio_client.dart';
import 'package:trip_planner_app/features/destinations/domain/entities/city.dart';

class CityModel extends City {
  CityModel({required super.name, required super.imageUrl});

  factory CityModel.fromJson(Map<String, dynamic> json, DioClient dioClient) {
    return CityModel(
      name: json['name'],
      imageUrl: dioClient.resolveImageUrl(json['imageUrl']),
    );
  }
}
