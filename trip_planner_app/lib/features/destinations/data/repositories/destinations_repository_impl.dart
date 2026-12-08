import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:trip_planner_app/core/error/exceptions.dart';
import 'package:trip_planner_app/core/error/failures.dart';
import 'package:trip_planner_app/core/usecase/usecase.dart';
import '../../domain/entities/city.dart';
import '../../domain/repositories/destinations_repository.dart';
import '../datasources/destinations_remote_datasource.dart';

class DestinationsRepositoryImpl implements DestinationsRepository {
  final DestinationsRemoteDataSource remoteDataSource;
  const DestinationsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<List<City>>> getCities() async {
    try {
      final models = await remoteDataSource.fetchCities();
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
