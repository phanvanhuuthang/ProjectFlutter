import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('📍 Đang cập nhật địa chỉ chi tiết cho ẩm thực và sự kiện...\n');

  final firestore = FirebaseFirestore.instance;

  // ===== CẬP NHẬT ĐỊA CHỈ ẨM THỰC =====
  print('🍜 Cập nhật địa chỉ ẩm thực...');
  final foodsRef = firestore.collection('foods');

  // Map tên món ăn với địa chỉ nhà hàng
  final foodBestPlaces = {
    'Bún bò Huế': [
      {
        'name': 'Bún Bò Đông Ba',
        'address': 'Đường Trần Hưng Đạo, phường Phú Hội, thành phố Huế',
        'rating': 4.5,
        'phone': '0234 3838 888',
      }
    ],
    'Cơm hến': [
      {
        'name': 'Cơm Hến Bà Ba',
        'address': 'Đường Nguyễn Bỉnh Khiêm, phường Vĩnh Ninh, thành phố Huế',
        'rating': 4.3,
        'phone': '0234 3845 123',
      }
    ],
    'Bánh khoái': [
      {
        'name': 'Bánh Khoái Lạc Thiện',
        'address': 'Đường Đinh Tiên Hoàng, phường Thuận Thành, thành phố Huế',
        'rating': 4.6,
        'phone': '0234 3826 456',
      }
    ],
    'Bánh bèo': [
      {
        'name': 'Nhà Hàng Bếp Nước',
        'address': 'Đường Lý Thường Kiệt, phường Phú Hội, thành phố Huế',
        'rating': 4.5,
        'phone': '0234 3822 789',
      }
    ],
    'Nem lụi': [
      {
        'name': 'Quán Nem Lụi Hương Giang',
        'address': 'Đường Bùi Thị Xuân, phường Phú Hội, thành phố Huế',
        'rating': 4.4,
        'phone': '0234 3831 234',
      }
    ],
    'Chè Huế': [
      {
        'name': 'Quán Chè Hẻm',
        'address': 'Đường Nguyễn Công Trứ, phường Phú Hội, thành phố Huế',
        'rating': 4.6,
        'phone': '0234 3829 567',
      }
    ],
    'Bánh bột lọc': [
      {
        'name': 'Bánh Bột Lọc Cô Hương',
        'address': 'Đường Phan Đình Phùng, phường Phú Hội, thành phố Huế',
        'rating': 4.5,
        'phone': '0234 3834 890',
      }
    ],
    'Bánh ít trần': [
      {
        'name': 'Bánh Ít Trần Cô Năm',
        'address': 'Đường Hùng Vương, phường Phú Hội, thành phố Huế',
        'rating': 4.3,
        'phone': '0234 3827 345',
      }
    ],
    'Mè xửng': [
      {
        'name': 'Mè Xửng Chợ Đông Ba',
        'address': 'Chợ Đông Ba, đường Trần Hưng Đạo, phường Phú Hội',
        'rating': 4.4,
        'phone': '0234 3821 678',
      }
    ],
    'Hến xúc bánh tráng': [
      {
        'name': 'Hến Xúc Cô Hoa',
        'address': 'Đường Võ Thị Sáu, phường Vĩnh Ninh, thành phố Huế',
        'rating': 4.2,
        'phone': '0234 3842 901',
      }
    ],
  };

  // ===== CẬP NHẬT ĐỊA CHỈ SỰ KIỆN =====
  print('\n🎉 Cập nhật địa chỉ sự kiện...');
  final eventsRef = firestore.collection('events');

  final eventLocations = {
    'Festival Huế': 'Khu vực Đại Nội Huế và các di tích lịch sử, thành phố Huế',
    'Lễ hội Áo dài': 'Đường Lê Lợi và bờ sông Hương, thành phố Huế',
    'Đêm hoàng cung':
        'Đại Nội Huế, đường 23 tháng 8, phường Thuận Hòa, thành phố Huế',
    'Lễ hội Đền Hòn Chén': 'Đền Hòn Chén, Ngọc Trản, thành phố Huế',
    'Tour Photography Huế - Săn Ảnh Đẹp':
        'Khởi hành từ Đại Nội Huế, đường 23 tháng 8, phường Thuận Hòa',
  };

  try {
    // Cập nhật ẩm thực
    final foodSnapshot = await foodsRef.get();
    int foodUpdated = 0;

    for (var doc in foodSnapshot.docs) {
      final name = doc.data()['name'] as String;
      if (foodBestPlaces.containsKey(name)) {
        await doc.reference.update({
          'bestPlaces': foodBestPlaces[name],
        });
        print('  ✅ $name: ${foodBestPlaces[name]![0]['address']}');
        foodUpdated++;
      }
    }
    print('\n  📊 Đã cập nhật $foodUpdated món ăn');

    // Cập nhật sự kiện
    final eventSnapshot = await eventsRef.get();
    int eventUpdated = 0;

    for (var doc in eventSnapshot.docs) {
      final name = doc.data()['name'] as String;
      if (eventLocations.containsKey(name)) {
        await doc.reference.update({
          'location': eventLocations[name],
        });
        print('  ✅ $name: ${eventLocations[name]}');
        eventUpdated++;
      }
    }
    print('\n  📊 Đã cập nhật $eventUpdated sự kiện');

    print('\n🎉 Hoàn thành!');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
