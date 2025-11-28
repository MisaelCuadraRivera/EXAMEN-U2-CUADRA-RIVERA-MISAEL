import 'package:flutter/foundation.dart';
import '../models/restaurant.dart';
import '../services/restaurant_service.dart';

class RestaurantViewModel extends ChangeNotifier {
  final RestaurantService _service = RestaurantService();
  List<Restaurant> _restaurants = [];
  bool _isLoading = false;
  String? _error;

  List<Restaurant> get restaurants => _restaurants;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadRestaurants() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _restaurants = await _service.loadRestaurants();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _restaurants = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

