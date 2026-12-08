import 'package:flutter/foundation.dart';
import '../../domain/entities/city.dart';
import '../../domain/usecases/get_cities.dart';

class DestinationsProvider extends ChangeNotifier {
  final GetCities _getCities;
  DestinationsProvider({required GetCities getCities}) : _getCities = getCities;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<City> _cities = [];
  List<City> get cities => _cities;

  Future<void> loadCities() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _getCities();
    if (result.failure != null) {
      _errorMessage = result.failure!.message;
    } else {
      _cities = result.data ?? const [];
    }

    _isLoading = false;
    notifyListeners();
  }
}
