import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:trip_planner_app/features/destinations/di/destinations_injection.dart';
import 'package:trip_planner_app/features/route_planner/di/trip_planner_injection.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  // Core External Dependencies
  sl.registerLazySingleton<http.Client>(
    () => http.Client(),
    dispose: (client) => client.close(),
  );

  // Feature Modules
  initDestinationsFeature(sl);
  initRoutePlannerFeature(sl);
}
