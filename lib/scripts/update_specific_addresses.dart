import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('📍 Đang cập nhật địa chỉ cụ thể cho ẩm thực và sự kiện...\n');

  final firestore = FirebaseFirestore.instance;

  // ===== CẬP NHẬT ĐỊA CHỈ ẨM THỰC =====
  print('🍜 Cập nhật địa chỉ ẩm thực...');
  final foodsRef = firestore.collection('foods');

  final foodAddressUpdates = {
    'Bún bò Huế': {
      'name': 'Bún Bò Đông Ba',
      'address': 'Chợ Đông Ba, Trần Hưng Đạo, Phú Hội, Thành phố Huế',
      'rating': 4.5,
      'phone': '0234 3838 888',
    },
    'Cơm hến': {
      'name': 'Cơm Hến Bà Ba',
      'address': 'Nguyễn Bỉnh Khiêm, Vĩnh Ninh, Thành phố Huế',
      'rating': 4.3,
      'phone': '0234 3845 123',
    },
    'Bánh khoái': {
      'name': 'Bánh Khoái Lạc Thiện',
      'address': 'Đinh Tiên Hoàng, Thuận Thành, Thành phố Huế',
      'rating': 4.6,
      'phone': '0234 3826 456',
    },
    'Bánh bèo': {
      'name': 'Nhà Hàng Bếp Nước',
      'address': 'Bến Ngự, Kim Long, Thành phố Huế',
      'rating': 4.5,
      'phone': '0234 3822 789',
    },
    'Nem lụi': {
      'name': 'Quán Nem Lụi Hương Giang',
      'address': 'Bùi Thị Xuân, Phú Hội, Thành phố Huế',
      'rating': 4.4,
      'phone': '0234 3831 234',
    },
    'Chè Huế': {
      'name': 'Quán Chè Hẻm',
      'address': 'Nguyễn Công Trứ, Phú Hội, Thành phố Huế',
      'rating': 4.6,
      'phone': '0234 3829 567',
    },
  };

  // ===== CẬP NHẬT ĐỊA CHỈ SỰ KIỆN =====
  print('\n🎉 Cập nhật địa chỉ sự kiện...');
  final eventsRef = firestore.collection('events');

  final eventAddressUpdates = {
    'Festival Huế': 'Đại Nội Huế, 23 Tháng 8, Thuận Hòa, Thành phố Huế',
    'Lễ hội Áo dài': 'Bờ sông Hương, Lê Lợi, Phú Hội, Thành phố Huế',
    'Đêm hoàng cung': 'Đại Nội Huế, 23 Tháng 8, Thuận Hòa, Thành phố Huế',
    'Tour Photography Huế - Săn Ảnh Đẹp':
        'Đại Nội Huế, 23 Tháng 8, Thuận Hòa, Thành phố Huế',
  };

  try {
    // Cập nhật ẩm thực
    final foodSnapshot = await foodsRef.get();
    int foodUpdated = 0;

    for (var doc in foodSnapshot.docs) {
      final name = doc.data()['name'] as String;
      if (foodAddressUpdates.containsKey(name)) {
        final updateData = foodAddressUpdates[name]!;
        await doc.reference.update({
          'bestPlaces': [updateData],
        });
        print('  ✅ $name: ${updateData['address']}');
        foodUpdated++;
      }
    }
    print('\n  📊 Đã cập nhật $foodUpdated món ăn');

    // Cập nhật sự kiện
    final eventSnapshot = await eventsRef.get();
    int eventUpdated = 0;

    for (var doc in eventSnapshot.docs) {
      final name = doc.data()['name'] as String;
      if (eventAddressUpdates.containsKey(name)) {
        await doc.reference.update({
          'location': eventAddressUpdates[name],
        });
        print('  ✅ $name: ${eventAddressUpdates[name]}');
        eventUpdated++;
      }
    }
    print('\n  📊 Đã cập nhật $eventUpdated sự kiện');

    print('\n🎉 Hoàn thành!');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
