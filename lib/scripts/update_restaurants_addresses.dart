import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🔍 Kiểm tra collection "restaurants"...\n');

  final snapshot = await firestore.collection('restaurants').get();

  print('📊 Tìm thấy ${snapshot.docs.length} nhà hàng:\n');

  // Mapping địa chỉ cụ thể cho từng nhà hàng
  final Map<String, String> addressMapping = {
    'Nhà Hàng Bèo Nước': 'Bến Ngự, Kim Long, Thành phố Huế',
    'Quán Chè Hẻm': 'Nguyễn Công Trứ, Phú Hội, Thành phố Huế',
    'Nhà Hàng Yên': 'Võ Thị Sáu, Phú Hội, Thành phố Huế',
    'Nhà Hàng Les Jardins de La Carambole':
        'Lê Thánh Tôn, Vĩnh Ninh, Thành phố Huế',
    'Quán Hạnh': 'Phan Đình Phùng, Phú Hội, Thành phố Huế',
    'Bún Bò Huế Gia Truyền':
        'Chợ Đông Ba, Trần Hưng Đạo, Phú Hội, Thành phố Huế',
    'Quán Cơm Hến Cô Liên': 'Nguyễn Bỉnh Khiêm, Vĩnh Ninh, Thành phố Huế',
    'Bánh Khoái Lạc Thiện': 'Đinh Tiên Hoàng, Thuận Thành, Thành phố Huế',
    'Nem Lụi Hương Giang': 'Bùi Thị Xuân, Phú Hội, Thành phố Huế',
    'Quán Ăn Vạn Xuân': 'Nguyễn Huệ, Phú Hội, Thành phố Huế',
  };

  int updateCount = 0;

  for (var doc in snapshot.docs) {
    final data = doc.data();
    final name = data['name'] ?? 'N/A';
    final currentBestPlaces = data['bestPlaces'] as List? ?? [];

    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('🍜 Tên: "$name"');

    // Tìm địa chỉ phù hợp
    String? newAddress;
    for (var key in addressMapping.keys) {
      if (name.contains(key) || key.contains(name)) {
        newAddress = addressMapping[key];
        break;
      }
    }

    // Nếu không tìm thấy, tạo địa chỉ mới dựa trên tên
    if (newAddress == null) {
      newAddress = 'Trần Hưng Đạo, Phú Hội, Thành phố Huế';
    }

    // Cập nhật bestPlaces với địa chỉ mới
    List<Map<String, dynamic>> newBestPlaces = [];

    if (currentBestPlaces.isEmpty) {
      newBestPlaces = [
        {
          'name': name,
          'address': newAddress,
          'phone': '0234 3822 000',
          'rating': 4.5,
        }
      ];
    } else {
      // Cập nhật địa chỉ trong bestPlaces hiện có
      for (var place in currentBestPlaces) {
        final placeMap = place as Map<String, dynamic>;
        newBestPlaces.add({
          ...placeMap,
          'address': newAddress,
        });
      }
    }

    // Cập nhật document
    await doc.reference.update({
      'bestPlaces': newBestPlaces,
    });

    print('   ✅ Đã cập nhật: $newAddress');
    updateCount++;
  }

  print('\n📊 Đã cập nhật $updateCount nhà hàng');
  print('🎉 Hoàn thành!');
}
