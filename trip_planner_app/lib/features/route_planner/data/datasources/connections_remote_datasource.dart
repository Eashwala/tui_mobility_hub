import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:trip_planner_app/core/error/exceptions.dart';

import '../models/flight_connection_model.dart';

abstract interface class ConnectionsRemoteDataSource {
  Future<List<FlightConnectionModel>> fetchConnections();
}

class ConnectionsRemoteDataSourceImpl implements ConnectionsRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  const ConnectionsRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<List<FlightConnectionModel>> fetchConnections() async {
    final response = await client.get(Uri.parse('$baseUrl/connections'));

    if (response.statusCode != 200) {
      throw ServerException(
        message: 'Failed to load flight connections',
        statusCode: response.statusCode,
      );
    }

    try {
      final decoded = jsonDecode(response.body);
      final List<dynamic> list = decoded is List
          ? decoded
          : (decoded['connections'] as List<dynamic>);

      return list
          .map(
            (item) =>
                FlightConnectionModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      if (e is ParsingException) rethrow;
      throw ParsingException('Malformed /connections JSON response: $e');
    }
  }
}
