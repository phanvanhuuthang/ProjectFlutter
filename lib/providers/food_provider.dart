import 'package:flutter/foundation.dart';
import '../models/food_model.dart';
import '../services/firebase_service.dart';

class FoodProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<Food> _foods = [];
  bool _isLoading = false;
  String _error = '';

  List<Food> get foods => _foods;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchFoods() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _foods = await _firebaseService.getFoods();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Food?> getFoodById(String id) async {
    return await _firebaseService.getFoodById(id);
  }

  List<Food> getFoodsByCategory(String category) {
    if (category == 'Tất cả') return _foods;
    return _foods.where((f) => f.category == category).toList();
  }

  List<Food> getFoodsByType(String type) {
    return _foods.where((f) => f.type == type).toList();
  }

  List<Food> searchFoods(String query) {
    if (query.isEmpty) return _foods;

    return _foods
        .where((food) =>
            food.name.toLowerCase().contains(query.toLowerCase()) ||
            food.description.toLowerCase().contains(query.toLowerCase()) ||
            food.category.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  List<Food> filterBySpicyLevel(int maxLevel) {
    return _foods.where((f) => f.spicyLevel <= maxLevel).toList();
  }

  List<Food> sortByRating() {
    List<Food> sorted = List.from(_foods);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  List<Food> sortByPrice() {
    List<Food> sorted = List.from(_foods);
    sorted.sort((a, b) => a.avgPrice.compareTo(b.avgPrice));
    return sorted;
  }

  // ==================== CRUD OPERATIONS ====================

  /// Create a new food
  Future<bool> addFood(Food food) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      String? foodId = await _firebaseService.createFood(food);
      if (foodId != null) {
        await fetchFoods();
        return true;
      }
      _error = 'Tạo món ăn thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi tạo món ăn: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update an existing food
  Future<bool> updateFood(String foodId, Map<String, dynamic> data) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.updateFood(foodId, data);
      if (success) {
        await fetchFoods();
        return true;
      }
      _error = 'Cập nhật món ăn thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi cập nhật món ăn: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete a food
  Future<bool> deleteFood(String foodId) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.deleteFood(foodId);
      if (success) {
        _foods.removeWhere((food) => food.id == foodId);
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Xóa món ăn thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi xóa món ăn: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
