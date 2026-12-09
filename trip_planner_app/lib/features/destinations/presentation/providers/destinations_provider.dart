import 'package:flutter/material.dart';
import 'package:trip_planner_app/features/destinations/domain/usecases/get_cities.dart';

import '../../domain/entities/city.dart';

class DestinationsProvider extends ChangeNotifier {
  final GetCities getCities;

  DestinationsProvider({required this.getCities});

  List<City> _destinations = [];

  bool _isLoading = false;

  String? _errorMessage;

  List<City> get destinations => _destinations;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  Future<void> loadDestinations() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      _destinations = await getCities();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> retry() async {
    await loadDestinations();
  }
}
