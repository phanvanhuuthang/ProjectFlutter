import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🔍 Đang kiểm tra và cập nhật vị trí cho các khách sạn...');

  final firestore = FirebaseFirestore.instance;
  final hotelsRef = firestore.collection('hotels');

  try {
    // Lấy tất cả khách sạn
    final snapshot = await hotelsRef.get();
    print('📊 Tìm thấy ${snapshot.docs.length} khách sạn');

    int updated = 0;
    int alreadyHasLocation = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final currentLocation = data['location'] as String?;

      // Kiểm tra nếu location rỗng hoặc không phải "Huế"
      if (currentLocation == null || currentLocation.isEmpty) {
        print('⚠️  ${data['name']}: Không có location, cập nhật thành "Huế"');
        await doc.reference.update({'location': 'Huế'});
        updated++;
      } else if (currentLocation != 'Huế') {
        print(
            '⚠️  ${data['name']}: Location hiện tại: "$currentLocation", cập nhật thành "Huế"');
        await doc.reference.update({'location': 'Huế'});
        updated++;
      } else {
        print('✅ ${data['name']}: Đã có location = "Huế"');
        alreadyHasLocation++;
      }
    }

    print('\n🎉 Hoàn thành!');
    print('✅ Đã có sẵn: $alreadyHasLocation khách sạn');
    print('🔄 Đã cập nhật: $updated khách sạn');
    print('📍 Tất cả khách sạn giờ đều có location = "Huế"');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
