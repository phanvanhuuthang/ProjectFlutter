import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🎉 Cập nhật địa chỉ cho collection "tours" (sự kiện)...\n');

  final snapshot = await firestore.collection('tours').get();

  print('📊 Tìm thấy ${snapshot.docs.length} sự kiện:\n');

  // Mapping địa chỉ cụ thể cho từng sự kiện
  final Map<String, String> addressMapping = {
    'Festival Huế': 'Đại Nội Huế, 23 Tháng 8, Thuận Hòa, Thành phố Huế',
    'Lễ hội Áo dài': 'Bờ sông Hương, Lê Lợi, Phú Hội, Thành phố Huế',
    'Đêm hoàng cung': 'Đại Nội Huế, 23 Tháng 8, Thuận Hòa, Thành phố Huế',
    'Tour Photography': 'Cầu Trường Tiền, Lê Lợi, Phú Hội, Thành phố Huế',
    'Tour Đại Nội': 'Đại Nội Huế, 23 Tháng 8, Thuận Hòa, Thành phố Huế',
    'Tour Lăng Tẩm': 'Lăng Tự Đức, Thủy Xuân, Thành phố Huế',
    'Tour Sông Hương': 'Bến thuyền Tòa Khâm, Lê Lợi, Phú Hội, Thành phố Huế',
    'Tour Chùa Thiên Mụ': 'Chùa Thiên Mụ, Kim Long, Thành phố Huế',
    'Tour Ẩm Thực': 'Chợ Đông Ba, Trần Hưng Đạo, Phú Hội, Thành phố Huế',
    'Tour Làng Nghề': 'Làng hương Thủy Xuân, Thủy Xuân, Thành phố Huế',
    'City Tour Huế': 'Trung tâm thành phố, Lê Lợi, Phú Hội, Thành phố Huế',
    'Sunset Tour': 'Đồi Vọng Cảnh, Thủy Biều, Thành phố Huế',
  };

  int updateCount = 0;

  for (var doc in snapshot.docs) {
    final data = doc.data();
    final name = data['name'] ?? 'N/A';

    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('🎭 Tên: "$name"');

    // Tìm địa chỉ phù hợp
    String? newLocation;
    for (var key in addressMapping.keys) {
      if (name.toLowerCase().contains(key.toLowerCase()) ||
          key.toLowerCase().contains(name.toLowerCase())) {
        newLocation = addressMapping[key];
        break;
      }
    }

    // Nếu không tìm thấy, tạo địa chỉ mới dựa trên nội dung
    if (newLocation == null) {
      if (name.toLowerCase().contains('đại nội') ||
          name.toLowerCase().contains('hoàng cung')) {
        newLocation = 'Đại Nội Huế, 23 Tháng 8, Thuận Hòa, Thành phố Huế';
      } else if (name.toLowerCase().contains('lăng') ||
          name.toLowerCase().contains('tự đức') ||
          name.toLowerCase().contains('minh mạng')) {
        newLocation = 'Lăng Tự Đức, Thủy Xuân, Thành phố Huế';
      } else if (name.toLowerCase().contains('sông hương') ||
          name.toLowerCase().contains('thuyền')) {
        newLocation = 'Bến thuyền Tòa Khâm, Lê Lợi, Phú Hội, Thành phố Huế';
      } else if (name.toLowerCase().contains('chùa') ||
          name.toLowerCase().contains('thiên mụ')) {
        newLocation = 'Chùa Thiên Mụ, Kim Long, Thành phố Huế';
      } else {
        newLocation = 'Trung tâm thành phố Huế, Lê Lợi, Phú Hội, Thành phố Huế';
      }
    }

    // Cập nhật document với location mới
    await doc.reference.update({
      'location': newLocation,
    });

    print('   ✅ Đã cập nhật: $newLocation');
    updateCount++;
  }

  print('\n📊 Đã cập nhật $updateCount sự kiện');
  print('🎉 Hoàn thành!');
}
