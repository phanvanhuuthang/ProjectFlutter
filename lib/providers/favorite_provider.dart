import 'package:flutter/foundation.dart';
import '../services/firebase_service.dart';

class FavoriteProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<String> _favoriteIds = [];
  bool _isLoading = false;

  List<String> get favoriteIds => _favoriteIds;
  bool get isLoading => _isLoading;
  int get favoriteCount => _favoriteIds.length;

  /// Check if an item is in favorites
  bool isFavorite(String itemId) {
    return _favoriteIds.contains(itemId);
  }

  /// Load user's favorites
  void loadFavorites(String userId) {
    _firebaseService.getFavorites(userId).listen((favorites) {
      _favoriteIds = favorites;
      notifyListeners();
    });
  }

  /// Toggle favorite status for an item
  Future<void> toggleFavorite(String userId, String itemId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firebaseService.toggleFavorite(userId, itemId);
      
      // Update local list
      if (_favoriteIds.contains(itemId)) {
        _favoriteIds.remove(itemId);
      } else {
        _favoriteIds.add(itemId);
      }
    } catch (e) {
      debugPrint('Error toggling favorite: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Clear favorites (for logout)
  void clearFavorites() {
    _favoriteIds = [];
    notifyListeners();
  }
}
