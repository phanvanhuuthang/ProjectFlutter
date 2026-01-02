import 'package:flutter/foundation.dart';
import '../models/hotel_model.dart';
import '../services/firebase_service.dart';

class HotelProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<Hotel> _hotels = [];
  bool _isLoading = false;
  String _error = '';

  List<Hotel> get hotels => _hotels;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchHotels() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _firebaseService.getHotels().listen((hotels) {
        _hotels = hotels;
        _isLoading = false;
        notifyListeners();
      });
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Hotel?> getHotelById(String id) async {
    return await _firebaseService.getHotelById(id);
  }

  List<Hotel> searchHotels(String query) {
    if (query.isEmpty) return _hotels;
    
    return _hotels.where((hotel) =>
      hotel.name.toLowerCase().contains(query.toLowerCase()) ||
      hotel.location.toLowerCase().contains(query.toLowerCase()) ||
      hotel.address.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  List<Hotel> filterByPrice(double minPrice, double maxPrice) {
    return _hotels.where((hotel) =>
      hotel.price >= minPrice && hotel.price <= maxPrice
    ).toList();
  }

  List<Hotel> filterByRating(double minRating) {
    return _hotels.where((hotel) => hotel.rating >= minRating).toList();
  }

  List<Hotel> sortByPrice(bool ascending) {
    List<Hotel> sorted = List.from(_hotels);
    sorted.sort((a, b) => ascending 
        ? a.price.compareTo(b.price)
        : b.price.compareTo(a.price));
    return sorted;
  }

  List<Hotel> sortByRating() {
    List<Hotel> sorted = List.from(_hotels);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }
}