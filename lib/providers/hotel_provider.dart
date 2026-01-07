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
      print('📡 HotelProvider: Đang fetch hotels từ Firebase...');
      _firebaseService.getHotels().listen((hotels) {
        print('📦 HotelProvider: Nhận được ${hotels.length} hotels');
        _hotels = hotels;
        _isLoading = false;
        notifyListeners();
      }, onError: (error) {
        print('❌ HotelProvider: Lỗi stream - $error');
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      });
    } catch (e) {
      print('❌ HotelProvider: Lỗi catch - $e');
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

    return _hotels
        .where((hotel) =>
            hotel.name.toLowerCase().contains(query.toLowerCase()) ||
            hotel.location.toLowerCase().contains(query.toLowerCase()) ||
            hotel.address.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  List<Hotel> filterByPrice(double minPrice, double maxPrice) {
    return _hotels
        .where((hotel) => hotel.price >= minPrice && hotel.price <= maxPrice)
        .toList();
  }

  List<Hotel> filterByRating(double minRating) {
    return _hotels.where((hotel) => hotel.rating >= minRating).toList();
  }

  List<Hotel> sortByPrice(bool ascending) {
    List<Hotel> sorted = List.from(_hotels);
    sorted.sort((a, b) =>
        ascending ? a.price.compareTo(b.price) : b.price.compareTo(a.price));
    return sorted;
  }

  List<Hotel> sortByRating() {
    List<Hotel> sorted = List.from(_hotels);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  // ==================== CRUD OPERATIONS ====================

  /// Create a new hotel
  Future<bool> addHotel(Hotel hotel) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      String? hotelId = await _firebaseService.createHotel(hotel);
      if (hotelId != null) {
        // Refresh the list to include the new hotel
        await fetchHotels();
        return true;
      }
      _error = 'Tạo khách sạn thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi tạo khách sạn: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update an existing hotel
  Future<bool> updateHotel(String hotelId, Map<String, dynamic> data) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.updateHotel(hotelId, data);
      if (success) {
        // Refresh the list to reflect changes
        await fetchHotels();
        return true;
      }
      _error = 'Cập nhật khách sạn thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi cập nhật khách sạn: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete a hotel
  Future<bool> deleteHotel(String hotelId) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.deleteHotel(hotelId);
      if (success) {
        // Remove from local list immediately for better UX
        _hotels.removeWhere((hotel) => hotel.id == hotelId);
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Xóa khách sạn thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi xóa khách sạn: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
