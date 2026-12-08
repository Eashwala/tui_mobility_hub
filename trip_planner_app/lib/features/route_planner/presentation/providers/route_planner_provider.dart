import 'package:flutter/foundation.dart';

import '../../domain/entities/flight_connection.dart';
import '../../domain/entities/route_result.dart';
import '../../domain/usecases/find_cheapest_route.dart';
import '../../domain/usecases/get_connecion_usecase.dart';

class RoutePlannerProvider extends ChangeNotifier {
  final GetConnections _getConnections;
  final FindCheapestRoute _findCheapestRoute;

  RoutePlannerProvider({
    required GetConnections getConnections,
    required FindCheapestRoute findCheapestRoute,
  }) : _getConnections = getConnections,
       _findCheapestRoute = findCheapestRoute;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<FlightConnection> _connections = [];

  List<String> get availableCityNames {
    final names = _connections.expand((c) => [c.from, c.to]).toSet().toList()
      ..sort();
    return names;
  }

  String? _departureCity;
  String? get departureCity => _departureCity;

  String? _destinationCity;
  String? get destinationCity => _destinationCity;

  RouteResult? _routeResult;
  RouteResult? get routeResult => _routeResult;

  bool get isSameCitySelected =>
      _departureCity != null &&
      _destinationCity != null &&
      _departureCity == _destinationCity;

  bool get hasValidQuery =>
      _departureCity != null &&
      _destinationCity != null &&
      _departureCity != _destinationCity;

  bool get isNoRouteFound => hasValidQuery && _routeResult == null;

  Future<void> loadConnections() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _getConnections();

    if (result.failure != null) {
      _errorMessage = result.failure!.message;
    } else {
      _connections = result.data ?? const [];
      _recalculateRoute();
    }

    _isLoading = false;
    notifyListeners();
  }

  void setDeparture(String? city) {
    if (_departureCity == city) return;
    _departureCity = city;
    _recalculateRoute();
    notifyListeners();
  }

  void setDestination(String? city) {
    if (_destinationCity == city) return;
    _destinationCity = city;
    _recalculateRoute();
    notifyListeners();
  }

  void swapCities() {
    final temp = _departureCity;
    _departureCity = _destinationCity;
    _destinationCity = temp;
    _recalculateRoute();
    notifyListeners();
  }

  void _recalculateRoute() {
    if (!hasValidQuery) {
      _routeResult = null;
      return;
    }
    _routeResult = _findCheapestRoute(
      FindRouteParams(
        connections: _connections,
        departure: _departureCity!,
        destination: _destinationCity!,
      ),
    );
  }
}
