import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:trip_planner_app/core/error/exceptions.dart';
import '../models/city_model.dart';

abstract interface class DestinationsRemoteDataSource {
  Future<List<CityModel>> fetchCities();
}

class DestinationsRemoteDataSourceImpl implements DestinationsRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  const DestinationsRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<List<CityModel>> fetchCities() async {
    final response = await client.get(Uri.parse('$baseUrl/cities'));
    if (response.statusCode != 200) {
      throw ServerException(
        message: 'Failed to load cities',
        statusCode: response.statusCode,
      );
    }
    final decoded = jsonDecode(response.body);
    final List<dynamic> list = decoded is List
        ? decoded
        : (decoded['cities'] as List);
    return list
        .map((e) => CityModel.fromJson(e as Map<String, dynamic>, baseUrl))
        .toList();
  }
}
