import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../destinations/presentation/providers/destinations_provider.dart';
import '../../../destinations/presentation/widgets/destination_carousel.dart';
import '../providers/route_planner_provider.dart';
import '../widgets/route_result_section.dart';
import '../widgets/route_search_card.dart';

class TripPlannerScreen extends StatelessWidget {
  const TripPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final destinations = context.watch<DestinationsProvider>();
    final planner = context.watch<RoutePlannerProvider>();

    if (destinations.isLoading || planner.isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('TUI Mobility Hub')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final error = planner.errorMessage ?? destinations.errorMessage;
    if (error != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('TUI Mobility Hub')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off, size: 56, color: Colors.red),
                const SizedBox(height: 12),
                Text(error, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () {
                    destinations.getCities();
                    planner.loadConnections();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final allCities = <String>{
      ...destinations.destinations.map((c) => c.name),
      ...planner.availableCityNames,
    }.toList()..sort();

    if (allCities.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('TUI Mobility Hub')),
        body: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.flight_takeoff, size: 48, color: Colors.grey),
              SizedBox(height: 8),
              Text('No flight connections or cities available.'),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('TUI Mobility Hub')),
      body: RefreshIndicator(
        onRefresh: () =>
            Future.wait([destinations.getCities(), planner.loadConnections()]),
        child: ListView(
          children: [
            DestinationCarousel(
              cities: destinations.destinations,
              selectedDestination: planner.destinationCity,
              onCitySelected: planner.setDestination,
            ),
            RouteSearchCard(
              cityNames: allCities,
              departure: planner.departureCity,
              destination: planner.destinationCity,
              onDepartureChanged: planner.setDeparture,
              onDestinationChanged: planner.setDestination,
              onSwap: planner.swapCities,
            ),
            if (planner.isSameCitySelected)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.info_outline, size: 40, color: Colors.blueGrey),
                    SizedBox(height: 8),
                    Text('Please select two different cities to plan a trip.'),
                  ],
                ),
              )
            else if (planner.isNoRouteFound)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.wrong_location, size: 48, color: Colors.orange),
                    SizedBox(height: 8),
                    Text(
                      'No route found between the selected cities.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              )
            else if (planner.routeResult != null)
              RouteResultsSection(route: planner.routeResult!),
          ],
        ),
      ),
    );
  }
}
