import 'package:trip_planner_app/core/api_client/dio_client.dart';
import 'package:trip_planner_app/features/destinations/data/models/city_model.dart';

abstract interface class DestinationsRemoteDataSource {
  Future<List<CityModel>> fetchCities();
}

class DestinationsRemoteDataSourceImpl implements DestinationsRemoteDataSource {
  final DioClient client;

  const DestinationsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CityModel>> fetchCities() async {
    final response = await client.dio.get('/cities');

    final List<dynamic> data = response.data['cities'] as List<dynamic>;

    return data.map((json) {
      final city = CityModel.fromJson(json as Map<String, dynamic>, client);

      final imageUrl = client.resolveImageUrl(city.imageUrl);

      return CityModel(name: city.name, imageUrl: imageUrl);
    }).toList();
  }
}
