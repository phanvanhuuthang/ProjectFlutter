import 'package:flutter/foundation.dart';
import '../models/attraction_model.dart';
import '../services/firebase_service.dart';

class AttractionProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<Attraction> _attractions = [];
  bool _isLoading = false;
  String _error = '';

  List<Attraction> get attractions => _attractions;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchAttractions() async {
    print('🔄 AttractionProvider: Bắt đầu fetch attractions...');
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _attractions = await _firebaseService.getAttractions();
      print('✅ AttractionProvider: Đã load ${_attractions.length} attractions');
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('❌ AttractionProvider: Lỗi khi fetch - $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Attraction?> getAttractionById(String id) async {
    return await _firebaseService.getAttractionById(id);
  }

  List<Attraction> getAttractionsByCategory(String category) {
    if (category == 'Tất cả') return _attractions;
    return _attractions.where((a) => a.category == category).toList();
  }

  List<Attraction> searchAttractions(String query) {
    if (query.isEmpty) return _attractions;

    return _attractions
        .where((attraction) =>
            attraction.name.toLowerCase().contains(query.toLowerCase()) ||
            attraction.description
                .toLowerCase()
                .contains(query.toLowerCase()) ||
            (attraction.location?.toLowerCase().contains(query.toLowerCase()) ??
                false))
        .toList();
  }

  List<Attraction> getFreeAttractions() {
    return _attractions.where((a) => a.price == 0).toList();
  }

  List<Attraction> sortByRating() {
    List<Attraction> sorted = List.from(_attractions);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  // ==================== CRUD OPERATIONS ====================

  /// Create a new attraction
  Future<bool> addAttraction(Attraction attraction) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      String? attractionId =
          await _firebaseService.createAttraction(attraction);
      if (attractionId != null) {
        await fetchAttractions();
        return true;
      }
      _error = 'Tạo điểm tham quan thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi tạo điểm tham quan: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update an existing attraction
  Future<bool> updateAttraction(
      String attractionId, Map<String, dynamic> data) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success =
          await _firebaseService.updateAttraction(attractionId, data);
      if (success) {
        await fetchAttractions();
        return true;
      }
      _error = 'Cập nhật điểm tham quan thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi cập nhật điểm tham quan: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete an attraction
  Future<bool> deleteAttraction(String attractionId) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.deleteAttraction(attractionId);
      if (success) {
        _attractions.removeWhere((attraction) => attraction.id == attractionId);
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Xóa điểm tham quan thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi xóa điểm tham quan: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
