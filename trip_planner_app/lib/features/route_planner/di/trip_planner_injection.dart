import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:trip_planner_app/core/api_client/dio_client.dart';

import '../data/datasources/connections_remote_datasource.dart';
import '../data/repositories/connections_repository_impl.dart';
import '../domain/repositories/connections_repository.dart';
import '../domain/usecases/find_cheapest_route.dart';
import '../domain/usecases/get_connecion_usecase.dart';
import '../presentation/providers/route_planner_provider.dart';

void initRoutePlannerFeature(GetIt sl) {
  // Presentation
  sl.registerFactory<RoutePlannerProvider>(
    () => RoutePlannerProvider(
      getConnections: sl<GetConnections>(),
      findCheapestRoute: sl<FindCheapestRoute>(),
    ),
  );

  // Domain Use Cases
  sl.registerLazySingleton<GetConnections>(
    () => GetConnections(sl<ConnectionsRepository>()),
  );
  sl.registerLazySingleton<FindCheapestRoute>(() => const FindCheapestRoute());

  // Data Repositories
  sl.registerLazySingleton<ConnectionsRepository>(
    () => ConnectionsRepositoryImpl(sl<ConnectionsRemoteDataSource>()),
  );

  // Data Sources
  sl.registerLazySingleton<ConnectionsRemoteDataSource>(
    () => ConnectionsRemoteDataSourceImpl(dioClient: sl<DioClient>()),
  );
}
