import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:trip_planner_app/core/api_client/dio_client.dart';
import 'package:trip_planner_app/core/config/app_config.dart';

import '../data/datasources/destinations_remote_datasource.dart';
import '../data/repositories/destinations_repository_impl.dart';
import '../domain/repositories/destinations_repository.dart';
import '../domain/usecases/get_cities.dart';
import '../presentation/providers/destinations_provider.dart';

void initDestinationsFeature(GetIt sl) {
  // Presentation
  sl.registerFactory<DestinationsProvider>(
    () => DestinationsProvider(getCities: sl<GetCities>()),
  );

  // Domain Use Cases
  sl.registerLazySingleton<GetCities>(
    () => GetCities(sl<DestinationsRepository>()),
  );

  // Data Repositories
  sl.registerLazySingleton<DestinationsRepository>(
    () => DestinationsRepositoryImpl(sl<DestinationsRemoteDataSource>()),
  );

  // Data Sources
  sl.registerLazySingleton<DestinationsRemoteDataSource>(
    () => DestinationsRemoteDataSourceImpl(client: sl<DioClient>()),
  );
}
