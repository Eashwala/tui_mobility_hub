import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner_app/features/destinations/presentation/providers/destinations_provider.dart';
import 'package:trip_planner_app/features/route_planner/presentation/pages/trip_planner_screen.dart';
import 'package:trip_planner_app/features/route_planner/presentation/providers/route_planner_provider.dart';

import 'core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();

  runApp(const TuiMobilityApp());
}

class TuiMobilityApp extends StatelessWidget {
  const TuiMobilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<RoutePlannerProvider>(
          create: (_) => sl<RoutePlannerProvider>()..loadConnections(),
        ),
        ChangeNotifierProvider<DestinationsProvider>(
          create: (_) => sl<DestinationsProvider>()..loadDestinations(),
        ),
      ],
      child: MaterialApp(
        title: 'TUI Mobility Hub',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFFD40E14),
          useMaterial3: true,
        ),
        home: const TripPlannerScreen(),
      ),
    );
  }
}
