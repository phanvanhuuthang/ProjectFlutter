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
      // Dữ liệu demo
      _vehicles = [
        VehicleModel(
          id: '1',
          name: 'Honda SH 150i',
          type: 'Xe máy',
          category: 'Xe tay ga',
          description: 'Xe tay ga cao cấp, tiện nghi, tiết kiệm nhiên liệu',
          imageUrl:
              'https://images.unsplash.com/photo-1558981852-426c6c22a060?w=500',
          images: [
            'https://images.unsplash.com/photo-1558981852-426c6c22a060?w=500'
          ],
          pricePerDay: 150000,
          rating: 4.8,
          reviews: 45,
          reviewCount: 45,
          brand: 'Honda',
          color: 'Đỏ',
          seats: 2,
          transmission: null,
          fuelType: 'Xăng',
          year: 2023,
          features: ['ABS', 'SmartKey', 'Cốp rộng'],
          availableCount: 5,
          isAvailable: true,
          licensePlate: '75A1-12345',
          deposit: 2000000,
          condition: 'Mới 95%',
          requirements: ['CMND/CCCD', 'Đặt cọc'],
          location: 'Huế',
          ownerName: 'Anh Tuấn',
          ownerPhone: '0905123456',
        ),
        VehicleModel(
          id: '2',
          name: 'Toyota Vios',
          type: 'Xe ô tô',
          category: 'Sedan',
          description: 'Xe ô tô 4 chỗ, tự động, máy lạnh, phù hợp gia đình',
          imageUrl:
              'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=500',
          images: [
            'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=500'
          ],
          pricePerDay: 800000,
          rating: 4.9,
          reviews: 32,
          reviewCount: 32,
          brand: 'Toyota',
          color: 'Trắng',
          seats: 5,
          transmission: 'Tự động',
          fuelType: 'Xăng',
          year: 2022,
          features: ['Tự động', 'Máy lạnh', 'Camera lùi', 'Cảm biến'],
          availableCount: 3,
          isAvailable: true,
          licensePlate: '75A-56789',
          deposit: 5000000,
          condition: 'Mới 98%',
          requirements: ['Bằng lái B2', 'CMND/CCCD', 'Đặt cọc'],
          location: 'Huế',
          ownerName: 'Chị Hoa',
          ownerPhone: '0912345678',
        ),
        VehicleModel(
          id: '3',
          name: 'Xe đạp thể thao',
          type: 'Xe đạp',
          category: 'Thể thao',
          description: 'Xe đạp địa hình, phù hợp đi dạo quanh phố cổ',
          imageUrl:
              'https://images.unsplash.com/photo-1576435728678-68d0fbf94e91?w=500',
          images: [
            'https://images.unsplash.com/photo-1576435728678-68d0fbf94e91?w=500'
          ],
          pricePerDay: 50000,
          rating: 4.5,
          reviews: 28,
          reviewCount: 28,
          brand: 'Giant',
          color: 'Xanh',
          seats: 1,
          transmission: null,
          fuelType: 'Không',
          year: 2023,
          features: ['Phanh đĩa', '21 tốc độ', 'Nhẹ'],
          availableCount: 10,
          isAvailable: true,
          licensePlate: null,
          deposit: 300000,
          condition: 'Mới',
          requirements: ['CMND/CCCD'],
          location: 'Huế',
          ownerName: 'Anh Nam',
          ownerPhone: '0987654321',
        ),
        VehicleModel(
          id: '4',
          name: 'Honda Air Blade',
          type: 'Xe máy',
          category: 'Xe tay ga',
          description: 'Xe máy tiện dụng, tiết kiệm, dễ điều khiển',
          imageUrl:
              'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=500',
          images: [
            'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=500'
          ],
          pricePerDay: 120000,
          rating: 4.7,
          reviews: 52,
          reviewCount: 52,
          brand: 'Honda',
          color: 'Xanh',
          seats: 2,
          transmission: null,
          fuelType: 'Xăng',
          year: 2023,
          features: ['Tiết kiệm nhiên liệu', 'Cốp rộng'],
          availableCount: 8,
          isAvailable: true,
          licensePlate: '75B1-98765',
          deposit: 1500000,
          condition: 'Mới 90%',
          requirements: ['CMND/CCCD', 'Đặt cọc'],
          location: 'Huế',
          ownerName: 'Anh Minh',
          ownerPhone: '0934567890',
        ),
        VehicleModel(
          id: '5',
          name: 'Xe 16 chỗ Ford Transit',
          type: 'Xe du lịch',
          category: 'Van',
          description: 'Xe du lịch 16 chỗ, có tài xế, phù hợp đoàn',
          imageUrl:
              'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=500',
          images: [
            'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=500'
          ],
          pricePerDay: 1500000,
          rating: 4.9,
          reviews: 18,
          reviewCount: 18,
          brand: 'Ford',
          color: 'Bạc',
          seats: 16,
          transmission: 'Số sàn',
          fuelType: 'Dầu',
          year: 2021,
          features: ['Máy lạnh', 'Ghế nệm', 'Âm thanh'],
          availableCount: 2,
          isAvailable: true,
          licensePlate: '75C-11111',
          deposit: 8000000,
          condition: 'Tốt',
          requirements: ['Đặt cọc', 'Tài xế đi kèm'],
          location: 'Huế',
          ownerName: 'Anh Hùng',
          ownerPhone: '0901234567',
        ),
      ];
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

  // ==================== CRUD OPERATIONS ====================

  /// Create a new vehicle
  Future<bool> addVehicle(VehicleModel vehicle) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      String? vehicleId = await _firebaseService.createVehicle(vehicle);
      if (vehicleId != null) {
        await fetchVehicles();
        return true;
      }
      _error = 'Tạo phương tiện thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi tạo phương tiện: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update an existing vehicle
  Future<bool> updateVehicle(
      String vehicleId, Map<String, dynamic> data) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.updateVehicle(vehicleId, data);
      if (success) {
        await fetchVehicles();
        return true;
      }
      _error = 'Cập nhật phương tiện thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi cập nhật phương tiện: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete a vehicle
  Future<bool> deleteVehicle(String vehicleId) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.deleteVehicle(vehicleId);
      if (success) {
        _vehicles.removeWhere((vehicle) => vehicle.id == vehicleId);
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Xóa phương tiện thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi xóa phương tiện: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Import demo data to Firebase
  Future<bool> importDemoData() async {
    try {
      final demoVehicles = [
        {
          'name': 'Honda SH 150i',
          'type': 'Xe máy',
          'category': 'Xe tay ga',
          'description': 'Xe tay ga cao cấp, tiện nghi, tiết kiệm nhiên liệu',
          'imageUrl':
              'https://images.unsplash.com/photo-1558981852-426c6c22a060?w=500',
          'images': [
            'https://images.unsplash.com/photo-1558981852-426c6c22a060?w=500'
          ],
          'pricePerDay': 150000,
          'rating': 4.8,
          'reviews': 45,
          'reviewCount': 45,
          'brand': 'Honda',
          'color': 'Đỏ',
          'seats': 2,
          'transmission': null,
          'fuelType': 'Xăng',
          'year': 2023,
          'features': ['ABS', 'SmartKey', 'Cốp rộng'],
          'availableCount': 5,
          'isAvailable': true,
          'licensePlate': '75A1-12345',
          'deposit': 2000000,
          'condition': 'Mới 95%',
          'requirements': ['CMND/CCCD', 'Đặt cọc'],
          'location': 'Huế',
          'ownerName': 'Anh Tuấn',
          'ownerPhone': '0905123456',
        },
        {
          'name': 'Toyota Vios',
          'type': 'Xe ô tô',
          'category': 'Sedan',
          'description': 'Xe ô tô 4 chỗ, tự động, máy lạnh, phù hợp gia đình',
          'imageUrl':
              'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=500',
          'images': [
            'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=500'
          ],
          'pricePerDay': 800000,
          'rating': 4.9,
          'reviews': 32,
          'reviewCount': 32,
          'brand': 'Toyota',
          'color': 'Trắng',
          'seats': 5,
          'transmission': 'Tự động',
          'fuelType': 'Xăng',
          'year': 2022,
          'features': ['Tự động', 'Máy lạnh', 'Camera lùi', 'Cảm biến'],
          'availableCount': 3,
          'isAvailable': true,
          'licensePlate': '75A-56789',
          'deposit': 5000000,
          'condition': 'Mới 98%',
          'requirements': ['Bằng lái B2', 'CMND/CCCD', 'Đặt cọc'],
          'location': 'Huế',
          'ownerName': 'Chị Hoa',
          'ownerPhone': '0912345678',
        },
        {
          'name': 'Xe đạp thể thao',
          'type': 'Xe đạp',
          'category': 'Thể thao',
          'description': 'Xe đạp địa hình, phù hợp đi dạo quanh phố cổ',
          'imageUrl':
              'https://images.unsplash.com/photo-1576435728678-68d0fbf94e91?w=500',
          'images': [
            'https://images.unsplash.com/photo-1576435728678-68d0fbf94e91?w=500'
          ],
          'pricePerDay': 50000,
          'rating': 4.5,
          'reviews': 28,
          'reviewCount': 28,
          'brand': 'Giant',
          'color': 'Xanh',
          'seats': 1,
          'transmission': null,
          'fuelType': 'Không',
          'year': 2023,
          'features': ['Phanh đĩa', '21 tốc độ', 'Nhẹ'],
          'availableCount': 10,
          'isAvailable': true,
          'licensePlate': null,
          'deposit': 300000,
          'condition': 'Mới',
          'requirements': ['CMND/CCCD'],
          'location': 'Huế',
          'ownerName': 'Anh Nam',
          'ownerPhone': '0987654321',
        },
        {
          'name': 'Honda Air Blade',
          'type': 'Xe máy',
          'category': 'Xe tay ga',
          'description': 'Xe máy tiện dụng, tiết kiệm, dễ điều khiển',
          'imageUrl':
              'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=500',
          'images': [
            'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=500'
          ],
          'pricePerDay': 120000,
          'rating': 4.7,
          'reviews': 52,
          'reviewCount': 52,
          'brand': 'Honda',
          'color': 'Xanh',
          'seats': 2,
          'transmission': null,
          'fuelType': 'Xăng',
          'year': 2023,
          'features': ['Tiết kiệm nhiên liệu', 'Cốp rộng'],
          'availableCount': 8,
          'isAvailable': true,
          'licensePlate': '75B1-98765',
          'deposit': 1500000,
          'condition': 'Mới 90%',
          'requirements': ['CMND/CCCD', 'Đặt cọc'],
          'location': 'Huế',
          'ownerName': 'Anh Minh',
          'ownerPhone': '0934567890',
        },
        {
          'name': 'Xe 16 chỗ Ford Transit',
          'type': 'Xe du lịch',
          'category': 'Van',
          'description': 'Xe du lịch 16 chỗ, có tài xế, phù hợp đoàn',
          'imageUrl':
              'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=500',
          'images': [
            'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=500'
          ],
          'pricePerDay': 1500000,
          'rating': 4.9,
          'reviews': 18,
          'reviewCount': 18,
          'brand': 'Ford',
          'color': 'Bạc',
          'seats': 16,
          'transmission': 'Số sàn',
          'fuelType': 'Dầu',
          'year': 2021,
          'features': ['Máy lạnh', 'Ghế nệm', 'Âm thanh'],
          'availableCount': 2,
          'isAvailable': true,
          'licensePlate': '75C-11111',
          'deposit': 8000000,
          'condition': 'Tốt',
          'requirements': ['Đặt cọc', 'Tài xế đi kèm'],
          'location': 'Huế',
          'ownerName': 'Anh Hùng',
          'ownerPhone': '0901234567',
        },
      ];

      for (var vehicleData in demoVehicles) {
        final vehicle = VehicleModel.fromMap(vehicleData);
        await _firebaseService.createVehicle(vehicle);
      }

      return true;
    } catch (e) {
      _error = 'Lỗi khi import dữ liệu: ${e.toString()}';
      return false;
    }
  }
}
