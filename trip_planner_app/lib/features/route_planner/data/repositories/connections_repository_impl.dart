import 'dart:io';
import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/flight_connection.dart';
import '../../domain/repositories/connections_repository.dart';
import '../datasources/connections_remote_datasource.dart';

class ConnectionsRepositoryImpl implements ConnectionsRepository {
  final ConnectionsRemoteDataSource remoteDataSource;

  const ConnectionsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<List<FlightConnection>>> getConnections() async {
    try {
      final models = await remoteDataSource.fetchConnections();
      return (failure: null, data: models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return (
        failure: ServerFailure('${e.message} (${e.statusCode})'),
        data: null,
      );
    } on ParsingException catch (e) {
      return (failure: DataParsingFailure(e.message), data: null);
    } on SocketException {
      return (failure: const NetworkFailure(), data: null);
    } on http.ClientException catch (e) {
      return (failure: NetworkFailure(e.message), data: null);
    }
  }
}
