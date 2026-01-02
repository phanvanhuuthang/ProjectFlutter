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
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _attractions = await _firebaseService.getAttractions();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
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
    
    return _attractions.where((attraction) =>
      attraction.name.toLowerCase().contains(query.toLowerCase()) ||
      attraction.description.toLowerCase().contains(query.toLowerCase()) ||
      (attraction.location?.toLowerCase().contains(query.toLowerCase()) ?? false)
    ).toList();
  }

  List<Attraction> getFreeAttractions() {
    return _attractions.where((a) => a.price == 0).toList();
  }

  List<Attraction> sortByRating() {
    List<Attraction> sorted = List.from(_attractions);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }
}