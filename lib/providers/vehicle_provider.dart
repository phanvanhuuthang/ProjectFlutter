import 'package:flutter/foundation.dart';
import 'package:hue_travel_app/models/vehicle_model.dart';
import 'package:hue_travel_app/services/firebase_service.dart';

class VehicleProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<VehicleModel> _vehicles = [];
  bool _isLoading = false;
  String _error = '';

  List<VehicleModel> get vehicles => _vehicles;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchVehicles() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      // Get Vehicle list and convert to VehicleModel
      var vehicleList = await _firebaseService.getVehicles();
      _vehicles = vehicleList
          .map((v) => VehicleModel(
                id: v.id,
                name: v.name,
                type: v.type,
                category: v.category,
                description: v.description,
                imageUrl: v.imageUrl,
                images: v.images,
                pricePerDay: v.pricePerDay,
                rating: v.rating,
                reviews: v.reviews,
                reviewCount: v.reviewCount,
                brand: v.brand,
                color: v.color,
                seats: v.seats,
                transmission: v.transmission,
                fuelType: v.fuelType,
                year: v.year,
                features: v.features,
                availableCount: v.availableCount,
                isAvailable: v.isAvailable,
                licensePlate: v.licensePlate,
                deposit: v.deposit,
                condition: v.condition,
                requirements: v.requirements,
                location: v.location,
                ownerName: v.ownerName,
                ownerPhone: v.ownerPhone,
              ))
          .toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<VehicleModel?> getVehicleById(String id) async {
    var vehicle = await _firebaseService.getVehicleById(id);
    if (vehicle == null) return null;
    return VehicleModel(
      id: vehicle.id,
      name: vehicle.name,
      type: vehicle.type,
      category: vehicle.category,
      description: vehicle.description,
      imageUrl: vehicle.imageUrl,
      images: vehicle.images,
      pricePerDay: vehicle.pricePerDay,
      rating: vehicle.rating,
      reviews: vehicle.reviews,
      reviewCount: vehicle.reviewCount,
      brand: vehicle.brand,
      color: vehicle.color,
      seats: vehicle.seats,
      transmission: vehicle.transmission,
      fuelType: vehicle.fuelType,
      year: vehicle.year,
      features: vehicle.features,
      availableCount: vehicle.availableCount,
      isAvailable: vehicle.isAvailable,
      licensePlate: vehicle.licensePlate,
      deposit: vehicle.deposit,
      condition: vehicle.condition,
      requirements: vehicle.requirements,
      location: vehicle.location,
      ownerName: vehicle.ownerName,
      ownerPhone: vehicle.ownerPhone,
    );
  }

  List<VehicleModel> getVehiclesByType(String type) {
    if (type == 'Tất cả') return _vehicles;
    return _vehicles.where((v) => v.type == type).toList();
  }

  List<VehicleModel> getMotorbikes() {
    return _vehicles.where((v) => v.type == 'motorbike').toList();
  }

  List<VehicleModel> getBicycles() {
    return _vehicles.where((v) => v.type == 'bicycle').toList();
  }

  List<VehicleModel> searchVehicles(String query) {
    if (query.isEmpty) return _vehicles;

    return _vehicles
        .where((vehicle) =>
            vehicle.name.toLowerCase().contains(query.toLowerCase()) ||
            vehicle.description.toLowerCase().contains(query.toLowerCase()) ||
            vehicle.category.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  List<VehicleModel> filterByPrice(double maxPrice) {
    return _vehicles.where((v) => v.pricePerDay <= maxPrice).toList();
  }

  List<VehicleModel> sortByPrice(bool ascending) {
    List<VehicleModel> sorted = List.from(_vehicles);
    sorted.sort((a, b) => ascending
        ? a.pricePerDay.compareTo(b.pricePerDay)
        : b.pricePerDay.compareTo(a.pricePerDay));
    return sorted;
  }

  List<VehicleModel> sortByRating() {
    List<VehicleModel> sorted = List.from(_vehicles);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  List<VehicleModel> getAvailableVehicles() {
    return _vehicles.where((v) => v.availableCount > 0).toList();
  }

  void clearFilter() {
    // Reset to show all vehicles
    notifyListeners();
  }

  void filterByType(String type) {
    // Filter vehicles by type
    notifyListeners();
  }

  void filterByPriceRange(double minPrice, double maxPrice) {
    // Price range filtering is handled by UI filtering the vehicles list
    notifyListeners();
  }

  void sortVehicles(String sortBy) {
    // Sorting is handled by UI filtering the vehicles list
    notifyListeners();
  }
}
