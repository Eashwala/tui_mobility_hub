import 'package:collection/collection.dart';
import 'package:trip_planner_app/core/usecase/usecase.dart';

import '../entities/flight_connection.dart';
import '../entities/route_result.dart';

class FindRouteParams {
  final List<FlightConnection> connections;
  final String departure;
  final String destination;

  const FindRouteParams({
    required this.connections,
    required this.departure,
    required this.destination,
  });
}

class FindCheapestRoute implements SyncUseCase<RouteResult?, FindRouteParams> {
  const FindCheapestRoute();

  /// Dijkstra's Shortest-Path Algorithm using a binary min-heap.
  /// Time Complexity: O((V + E) log V)
  /// Space Complexity: O(V + E)
  @override
  RouteResult? call(FindRouteParams params) {
    final departure = params.departure.trim();
    final destination = params.destination.trim();

    if (departure.isEmpty || destination.isEmpty || departure == destination) {
      return null;
    }

    final Map<String, List<FlightConnection>> adjacencyList = {};
    for (final conn in params.connections) {
      if (conn.price < 0) continue;
      adjacencyList.putIfAbsent(conn.from, () => []).add(conn);
    }

    if (!adjacencyList.containsKey(departure)) return null;

    final Map<String, double> bestCost = {departure: 0.0};
    final Map<String, FlightConnection> previousLeg = {};
    final Set<String> visited = {};

    final priorityQueue = PriorityQueue<_QueueNode>(
      (a, b) => a.cost.compareTo(b.cost),
    );
    priorityQueue.add(_QueueNode(city: departure, cost: 0.0));

    while (priorityQueue.isNotEmpty) {
      final current = priorityQueue.removeFirst();

      if (visited.contains(current.city)) continue;
      visited.add(current.city);

      if (current.city == destination) break;

      final outgoingLegs = adjacencyList[current.city] ?? const [];
      for (final leg in outgoingLegs) {
        if (visited.contains(leg.to)) continue;

        final candidateCost = current.cost + leg.price;
        final recordedCost = bestCost[leg.to] ?? double.infinity;

        if (candidateCost < recordedCost) {
          bestCost[leg.to] = candidateCost;
          previousLeg[leg.to] = leg;
          priorityQueue.add(_QueueNode(city: leg.to, cost: candidateCost));
        }
      }
    }

    if (!previousLeg.containsKey(destination)) return null;

    final List<FlightConnection> reversedPath = [];
    String? currentCity = destination;

    while (currentCity != null && currentCity != departure) {
      final leg = previousLeg[currentCity];
      if (leg == null) return null;
      reversedPath.add(leg);
      currentCity = leg.from;
    }

    final orderedLegs = reversedPath.reversed.toList();
    final totalPrice = orderedLegs.fold<double>(
      0.0,
      (sum, leg) => sum + leg.price,
    );

    return RouteResult(legs: orderedLegs, totalPrice: totalPrice);
  }
}

class _QueueNode {
  final String city;
  final double cost;

  const _QueueNode({required this.city, required this.cost});
}
