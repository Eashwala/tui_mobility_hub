import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:trip_planner_app/core/api_client/dio_client.dart';
import 'package:trip_planner_app/features/destinations/di/destinations_injection.dart';
import 'package:trip_planner_app/features/route_planner/di/trip_planner_injection.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  // Core Network Client

  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerLazySingleton<DioClient>(() => DioClient());

  // Feature Modules
  initDestinationsFeature(sl);
  initRoutePlannerFeature(sl);
}
