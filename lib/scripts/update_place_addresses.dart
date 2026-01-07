import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('📍 Đang cập nhật địa chỉ chi tiết cho các địa điểm...\n');

  final firestore = FirebaseFirestore.instance;
  final placesRef = firestore.collection('places');

  // Địa chỉ cụ thể của các địa điểm ở Huế
  final placeAddresses = {
    'Đại Nội Huế': 'Đường 23 tháng 8, phường Thuận Hòa, thành phố Huế',
    'Lăng Khải Định': 'Thôn Thủy Bằng, xã Thủy Bằng, thành phố Huế',
    'Lăng Tự Đức': 'Thôn Dương Xuân Thượng, xã Thủy Xuân, thành phố Huế',
    'Lăng Minh Mạng': 'Thôn Cam Khê, xã Hương Thọ, thành phố Huế',
    'Chùa Thiên Mụ': 'Đường Kim Long, phường Kim Long, thành phố Huế',
    'Đền Hòn Chén': 'Ngọc Trản, thành phố Huế',
    'Chợ Đông Ba': 'Đường Trần Hưng Đạo, phường Phú Hội, thành phố Huế',
    'Cầu Trường Tiền': 'Đường Lê Lợi, phường Phú Hội, thành phố Huế',
    'Sông Hương': 'Chảy qua thành phố Huế, tỉnh Thừa Thiên Huế',
    'Bãi biển Thuận An': 'Phường Thuận An, thành phố Huế',
    'Bãi biển Lăng Cô': 'Xã Lăng Cô, huyện Phú Lộc, tỉnh Thừa Thiên Huế',
    'Hồ Thủy Tiên': 'Thôn An Cựu, phường An Cựu, thành phố Huế',
    'Hồ Thuỷ Tiên': 'Thôn An Cựu, phường An Cựu, thành phố Huế',
    'Đồi Vọng Cảnh': 'Đường Nguyễn Hoàng, phường An Cựu, thành phố Huế',
    'Vườn Quốc Gia Bạch Mã': 'Xã Phú Sơn, huyện Phú Lộc, tỉnh Thừa Thiên Huế',
    'Vườn quốc gia Bạch Mã': 'Xã Phú Sơn, huyện Phú Lộc, tỉnh Thừa Thiên Huế',
    'Làng hương Thủy Xuân': 'Xã Thủy Xuân, thành phố Huế',
  };

  try {
    final snapshot = await placesRef.get();
    print('📊 Tìm thấy ${snapshot.docs.length} địa điểm\n');

    int updated = 0;
    int notFound = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final name = data['name'] as String;

      if (placeAddresses.containsKey(name)) {
        await doc.reference.update({
          'address': placeAddresses[name],
        });
        print('✅ $name: ${placeAddresses[name]}');
        updated++;
      } else {
        print('⚠️  $name: Chưa có địa chỉ trong danh sách');
        notFound++;
      }
    }

    print('\n🎉 Hoàn thành!');
    print('✅ Đã cập nhật: $updated địa điểm');
    print('⚠️  Chưa cập nhật: $notFound địa điểm');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
