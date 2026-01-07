import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🍜 Cập nhật địa chỉ cho tất cả món ăn...\n');

  // Lấy tất cả foods
  final foodsSnapshot = await firestore.collection('foods').get();

  // Mapping địa chỉ cụ thể cho mỗi món
  final Map<String, Map<String, dynamic>> foodAddresses = {
    'Bánh bèo': {
      'name': 'Nhà Hàng Bếp Nước',
      'address': 'Bến Ngự, Kim Long, Thành phố Huế',
      'phone': '0234 3828 279',
      'rating': 4.5,
    },
    'Bún bò Huế': {
      'name': 'Bún Bò Đông Ba',
      'address': 'Chợ Đông Ba, Trần Hưng Đạo, Phú Hội, Thành phố Huế',
      'phone': '0234 3822 533',
      'rating': 4.6,
    },
    'Cơm hến': {
      'name': 'Cơm Hến Bà Ba',
      'address': 'Nguyễn Bỉnh Khiêm, Vĩnh Ninh, Thành phố Huế',
      'phone': '0234 3845 678',
      'rating': 4.4,
    },
    'Bánh khoái': {
      'name': 'Bánh Khoái Lạc Thiện',
      'address': 'Đinh Tiên Hoàng, Thuận Thành, Thành phố Huế',
      'phone': '0234 3826 428',
      'rating': 4.3,
    },
    'Nem lụi': {
      'name': 'Quán Nem Lụi Hương Giang',
      'address': 'Bùi Thị Xuân, Phú Hội, Thành phố Huế',
      'phone': '0234 3823 567',
      'rating': 4.5,
    },
    'Chè Huế': {
      'name': 'Quán Chè Hẻm',
      'address': 'Nguyễn Công Trứ, Phú Hội, Thành phố Huế',
      'phone': '0234 3827 890',
      'rating': 4.6,
    },
    'Bánh lọc': {
      'name': 'Bánh Lọc Cô Hoa',
      'address': 'Phan Đình Phùng, Phú Hội, Thành phố Huế',
      'phone': '0234 3825 123',
      'rating': 4.4,
    },
    'Bánh nậm': {
      'name': 'Bánh Nậm Thuận Hòa',
      'address': 'Lê Quý Đôn, Thuận Hòa, Thành phố Huế',
      'phone': '0234 3829 456',
      'rating': 4.3,
    },
    'Mè xửng': {
      'name': 'Mè Xửng Cầu Trường Tiền',
      'address': 'Bến Trường Tiền, Phú Hội, Thành phố Huế',
      'phone': '0234 3821 234',
      'rating': 4.5,
    },
    'Bánh ít trần': {
      'name': 'Bánh Ít Trần Xuân Hòa',
      'address': 'Phan Bội Châu, Vĩnh Ninh, Thành phố Huế',
      'phone': '0234 3826 789',
      'rating': 4.4,
    },
  };

  int updateCount = 0;

  for (var doc in foodsSnapshot.docs) {
    final data = doc.data();
    final name = data['name'] ?? '';

    if (foodAddresses.containsKey(name)) {
      final addressInfo = foodAddresses[name]!;

      // Cập nhật bestPlaces với địa chỉ cụ thể
      await doc.reference.update({
        'bestPlaces': [
          {
            'name': addressInfo['name'],
            'address': addressInfo['address'],
            'phone': addressInfo['phone'],
            'rating': addressInfo['rating'],
          }
        ],
      });

      print('✅ ${name}: ${addressInfo['address']}');
      updateCount++;
    }
  }

  print('\n📊 Đã cập nhật $updateCount món ăn');
  print('🎉 Hoàn thành!');
}
