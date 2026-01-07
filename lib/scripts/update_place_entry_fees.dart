import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🎫 Đang cập nhật giá vé cho các địa điểm...\n');

  final firestore = FirebaseFirestore.instance;
  final placesRef = firestore.collection('places');

  // Giá vé thực tế của các địa điểm ở Huế (VNĐ)
  final placeEntryFees = {
    'Đại Nội Huế': {
      'entryFee': 200000,
      'price': 200000,
      'openTime': '7:00 - 17:30',
      'duration': '2-3 giờ',
    },
    'Lăng Khải Định': {
      'entryFee': 150000,
      'price': 150000,
      'openTime': '7:00 - 17:30',
      'duration': '1-2 giờ',
    },
    'Lăng Tự Đức': {
      'entryFee': 150000,
      'price': 150000,
      'openTime': '7:00 - 17:30',
      'duration': '1.5-2 giờ',
    },
    'Lăng Minh Mạng': {
      'entryFee': 150000,
      'price': 150000,
      'openTime': '7:00 - 17:30',
      'duration': '1-2 giờ',
    },
    'Chùa Thiên Mụ': {
      'entryFee': 0,
      'price': 0,
      'openTime': '6:00 - 18:00',
      'duration': '30-45 phút',
    },
    'Đền Hòn Chén': {
      'entryFee': 0,
      'price': 0,
      'openTime': '6:00 - 18:00',
      'duration': '1 giờ',
    },
    'Chợ Đông Ba': {
      'entryFee': 0,
      'price': 0,
      'openTime': '5:00 - 20:00',
      'duration': '1-2 giờ',
    },
    'Cầu Trường Tiền': {
      'entryFee': 0,
      'price': 0,
      'openTime': 'Cả ngày',
      'duration': '30 phút',
    },
    'Sông Hương': {
      'entryFee': 0,
      'price': 0,
      'openTime': 'Cả ngày',
      'duration': '1-2 giờ (tour thuyền)',
    },
    'Bãi biển Thuận An': {
      'entryFee': 0,
      'price': 0,
      'openTime': 'Cả ngày',
      'duration': '2-4 giờ',
    },
    'Bãi biển Lăng Cô': {
      'entryFee': 0,
      'price': 0,
      'openTime': 'Cả ngày',
      'duration': '2-4 giờ',
    },
    'Hồ Thủy Tiên': {
      'entryFee': 0,
      'price': 0,
      'openTime': 'Cả ngày',
      'duration': '1-2 giờ',
    },
    'Hồ Thuỷ Tiên': {
      'entryFee': 0,
      'price': 0,
      'openTime': 'Cả ngày',
      'duration': '1-2 giờ',
    },
    'Đồi Vọng Cảnh': {
      'entryFee': 0,
      'price': 0,
      'openTime': 'Cả ngày',
      'duration': '1-2 giờ',
    },
    'Vườn Quốc Gia Bạch Mã': {
      'entryFee': 60000,
      'price': 60000,
      'openTime': '7:00 - 17:00',
      'duration': '4-6 giờ',
    },
    'Vườn quốc gia Bạch Mã': {
      'entryFee': 60000,
      'price': 60000,
      'openTime': '7:00 - 17:00',
      'duration': '4-6 giờ',
    },
  };

  try {
    final snapshot = await placesRef.get();
    print('📊 Tìm thấy ${snapshot.docs.length} địa điểm\n');

    int updated = 0;
    int notFound = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final name = data['name'] as String;

      if (placeEntryFees.containsKey(name)) {
        final fees = placeEntryFees[name]!;
        await doc.reference.update({
          'entryFee': fees['entryFee'],
          'price': fees['price'],
          'openTime': fees['openTime'],
          'duration': fees['duration'],
        });
        print(
            '✅ $name: ${fees['entryFee']} đ - ${fees['openTime']} - ${fees['duration']}');
        updated++;
      } else {
        print('⚠️  $name: Chưa có trong danh sách cập nhật');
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
