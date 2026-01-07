import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  try {
    print('🔍 Đang kiểm tra các khách sạn...\n');

    // Lấy tất cả hotels
    final snapshot = await firestore.collection('hotels').get();
    print('📊 Tìm thấy ${snapshot.docs.length} khách sạn\n');

    int updatedCount = 0;
    int skippedCount = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final hotelName = data['name'] ?? 'Unknown';
      final rooms = data['rooms'] as List? ?? [];

      // Kiểm tra xem có rooms chưa
      if (rooms.isEmpty || !_hasValidRooms(rooms)) {
        print('⚠️  Khách sạn: $hotelName');
        print('   Chưa có phòng hoặc thông tin phòng không đầy đủ');
        print('   Đang cập nhật...');

        // Tạo rooms data dựa vào tên và giá khách sạn
        final newRooms = _generateRooms(hotelName, data);

        await doc.reference.update({'rooms': newRooms});

        print('   ✅ Đã cập nhật ${newRooms.length} loại phòng\n');
        updatedCount++;
      } else {
        print('✅ Khách sạn: $hotelName - Đã có ${rooms.length} loại phòng');
        skippedCount++;
      }
    }

    print('\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('🎉 Hoàn thành!');
    print('   Đã cập nhật: $updatedCount khách sạn');
    print('   Đã có sẵn: $skippedCount khách sạn');
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}

bool _hasValidRooms(List rooms) {
  if (rooms.isEmpty) return false;

  // Kiểm tra xem rooms có đầy đủ thông tin không
  for (var room in rooms) {
    if (room is! Map) return false;
    final roomMap = room as Map<String, dynamic>;

    // Kiểm tra các field bắt buộc
    if (!roomMap.containsKey('id') ||
        !roomMap.containsKey('name') ||
        !roomMap.containsKey('price') ||
        !roomMap.containsKey('capacity') ||
        !roomMap.containsKey('size') ||
        !roomMap.containsKey('bedType')) {
      return false;
    }
  }

  return true;
}

List<Map<String, dynamic>> _generateRooms(
    String hotelName, Map<String, dynamic> hotelData) {
  final basePrice =
      (hotelData['pricePerNight'] ?? hotelData['price'] ?? 800000.0).toDouble();
  final imageUrl = hotelData['imageUrl'] ?? '';
  final List<String> imageUrls =
      List<String>.from(hotelData['imageUrls'] ?? [imageUrl]);

  // Tạo 3 loại phòng với giá khác nhau
  return [
    {
      'id': 'standard',
      'name': 'Phòng Standard',
      'price': basePrice * 0.8, // 80% giá cơ bản
      'capacity': 2,
      'size': 25,
      'imageUrl': imageUrls.isNotEmpty ? imageUrls[0] : imageUrl,
      'bedType': 'Giường đôi',
      'description':
          'Phòng Standard tiện nghi với không gian ấm cúng, phù hợp cho 2 người.',
      'availableRooms': 8,
      'amenities': [
        'WiFi miễn phí',
        'Điều hòa',
        'TV màn hình phẳng',
        'Minibar',
        'Phòng tắm riêng',
      ],
      'gallery': imageUrls.isNotEmpty ? [imageUrls[0]] : [],
    },
    {
      'id': 'deluxe',
      'name': 'Phòng Deluxe',
      'price': basePrice, // Giá cơ bản
      'capacity': 2,
      'size': 30,
      'imageUrl': imageUrls.length > 1 ? imageUrls[1] : imageUrl,
      'bedType': 'Giường đôi King size',
      'description':
          'Phòng Deluxe sang trọng với thiết kế hiện đại, view đẹp và đầy đủ tiện nghi.',
      'availableRooms': 5,
      'amenities': [
        'WiFi miễn phí',
        'Điều hòa',
        'TV màn hình phẳng',
        'Minibar',
        'Két sắt',
        'Bồn tắm',
        'Ban công',
      ],
      'gallery':
          imageUrls.length > 1 ? [imageUrls[1], imageUrls[0]] : imageUrls,
    },
    {
      'id': 'suite',
      'name': 'Phòng Suite',
      'price': basePrice * 1.8, // 180% giá cơ bản
      'capacity': 4,
      'size': 50,
      'imageUrl': imageUrls.length > 2 ? imageUrls[2] : imageUrl,
      'bedType': 'Giường King + Sofa giường',
      'description':
          'Suite cao cấp với phòng khách riêng, không gian rộng rãi, view tuyệt đẹp.',
      'availableRooms': 2,
      'amenities': [
        'WiFi miễn phí',
        'Điều hòa',
        'TV màn hình phẳng',
        'Minibar',
        'Két sắt',
        'Bồn tắm Jacuzzi',
        'Phòng khách riêng',
        'Ban công lớn',
        'Máy pha cà phê',
      ],
      'gallery': imageUrls.length > 2
          ? [imageUrls[2], imageUrls[1], imageUrls[0]]
          : imageUrls,
    },
  ];
}
