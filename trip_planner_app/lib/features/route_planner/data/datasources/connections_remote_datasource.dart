import 'package:dio/dio.dart';
import 'package:trip_planner_app/core/api_client/dio_client.dart';

import '../models/flight_connection_model.dart';

abstract interface class ConnectionsRemoteDataSource {
  Future<List<FlightConnectionModel>> fetchConnections();
}

class ConnectionsRemoteDataSourceImpl implements ConnectionsRemoteDataSource {
  final DioClient dioClient;

  const ConnectionsRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<FlightConnectionModel>> fetchConnections() async {
    try {
      final response = await dioClient.dio.get('/connections');

      final Map<String, dynamic> json = response.data;

      final List<dynamic> data = json['connections'] as List<dynamic>;

      return data.map((json) => FlightConnectionModel.fromJson(json)).toList();
    } on DioException {
      rethrow;
    }
  }
}
