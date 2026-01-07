import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

/// Script để cập nhật ngày tháng của các sự kiện
/// Chạy script này để update tất cả events lên ngày 10/01/2026
void main() async {
  print('🚀 Bắt đầu cập nhật ngày sự kiện...');

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;
  final eventsRef = firestore.collection('tours');

  try {
    // Lấy tất cả events
    final snapshot = await eventsRef.get();
    print('📦 Tìm thấy ${snapshot.docs.length} sự kiện');

    int updated = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final eventName = data['name'] ?? 'Unknown';

      print('\n📝 Đang cập nhật: $eventName');

      // Cập nhật ngày bắt đầu: 10/01/2026 8:00
      final newStartDate = DateTime(2026, 1, 10, 8, 0);

      // Cập nhật ngày kết thúc: 12/01/2026 22:00 (3 ngày sau)
      final newEndDate = DateTime(2026, 1, 12, 22, 0);

      // Cập nhật document
      await eventsRef.doc(doc.id).update({
        'startDate': Timestamp.fromDate(newStartDate),
        'endDate': Timestamp.fromDate(newEndDate),
      });

      updated++;
      print('✅ Đã cập nhật: $eventName');
      print('   Từ: ${data['startDate']} -> ${data['endDate']}');
      print('   Sang: $newStartDate -> $newEndDate');
    }

    print('\n✨ Hoàn thành! Đã cập nhật $updated sự kiện');
    print('📅 Tất cả sự kiện giờ bắt đầu từ 10/01/2026');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
