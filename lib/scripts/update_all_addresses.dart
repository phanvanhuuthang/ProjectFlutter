import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print(
      '📍 Đang cập nhật địa chỉ chi tiết cho khách sạn, ẩm thực và sự kiện...\n');

  final firestore = FirebaseFirestore.instance;

  // ===== CẬP NHẬT ĐỊA CHỈ KHÁCH SẠN =====
  print('🏨 Cập nhật địa chỉ khách sạn...');
  final hotelsRef = firestore.collection('hotels');
  final hotelAddresses = {
    'Eldora Hotel': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'Imperial Hotel Hue': 'Đường Hùng Vương, phường Phú Hội, thành phố Huế',
    'Indochine Palace': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'Romance Hotel': 'Đường Lý Thường Kiệt, phường Phú Hội, thành phố Huế',
    'Saigon Morin Hotel': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'Vinpearl Hotel Hue': 'Đường Nguyễn Huệ, phường Vĩnh Ninh, thành phố Huế',
    'Moonlight Hotel': 'Đường Phạm Ngũ Lão, phường Phú Hội, thành phố Huế',
    'Century Riverside Hotel': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'Ana Mandara Hue': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'Cherry Hotel': 'Đường Chu Văn An, phường Phú Hội, thành phố Huế',
    'Alba Spa Hotel': 'Đường Đoàn Hữu Trưng, phường Phú Hội, thành phố Huế',
    'Park View Hotel': 'Đường Duy Tân, phường Phú Hội, thành phố Huế',
    'Blue Boutique Hotel':
        'Đường Nguyễn Công Trứ, phường Phú Hội, thành phố Huế',
    'Asian Ruby Hotel': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'Hue Serene Palace Hotel': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'La Residence Hotel & Spa': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
  };

  // ===== CẬP NHẬT ĐỊA CHỈ ẨM THỰC =====
  print('\n🍜 Cập nhật địa chỉ ẩm thực...');
  final foodsRef = firestore.collection('foods');

  // Đây chỉ là placeholder - bạn cần cập nhật addresses trong bestPlaces
  // Vì food model sử dụng bestPlaces array chứa thông tin nhà hàng

  // ===== CẬP NHẬT ĐỊA CHỈ SỰ KIỆN =====
  print('\n🎉 Cập nhật địa chỉ sự kiện...');
  final eventsRef = firestore.collection('events');
  final eventAddresses = {
    'Festival Huế': 'Khu vực Đại Nội Huế và các di tích lịch sử, thành phố Huế',
    'Lễ hội Áo dài': 'Đường Lê Lợi và bờ sông Hương, thành phố Huế',
    'Đêm hoàng cung': 'Đại Nội Huế, đường 23 tháng 8, phường Thuận Hòa',
    'Lễ hội Đền Hòn Chén': 'Đền Hòn Chén, Ngọc Trản, thành phố Huế',
  };

  try {
    // Cập nhật khách sạn
    final hotelSnapshot = await hotelsRef.get();
    int hotelUpdated = 0;
    for (var doc in hotelSnapshot.docs) {
      final name = doc.data()['name'] as String;
      if (hotelAddresses.containsKey(name)) {
        await doc.reference.update({'address': hotelAddresses[name]});
        print('  ✅ $name');
        hotelUpdated++;
      }
    }
    print('  📊 Đã cập nhật $hotelUpdated khách sạn');

    // Cập nhật sự kiện
    final eventSnapshot = await eventsRef.get();
    int eventUpdated = 0;
    for (var doc in eventSnapshot.docs) {
      final name = doc.data()['name'] as String;
      if (eventAddresses.containsKey(name)) {
        await doc.reference.update({'location': eventAddresses[name]});
        print('  ✅ $name');
        eventUpdated++;
      }
    }
    print('  📊 Đã cập nhật $eventUpdated sự kiện');

    print('\n🎉 Hoàn thành tất cả!');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
