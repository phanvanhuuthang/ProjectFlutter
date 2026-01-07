import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

Future<void> addVehicleData() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;
  final vehiclesRef = firestore.collection('vehicles');

  // Dữ liệu xe demo
  final vehicles = [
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

  print('Đang thêm dữ liệu xe vào Firebase...');

  for (var vehicle in vehicles) {
    await vehiclesRef.add(vehicle);
    print('Đã thêm: ${vehicle['name']}');
  }

  print('Hoàn thành! Đã thêm ${vehicles.length} xe vào Firebase.');
}

void main() async {
  await addVehicleData();
}
