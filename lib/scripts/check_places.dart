import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('📋 Đang kiểm tra danh sách địa điểm...\n');

  final firestore = FirebaseFirestore.instance;
  final placesRef = firestore.collection('places');

  try {
    final snapshot = await placesRef.get();
    print('📊 Tổng số địa điểm: ${snapshot.docs.length}\n');

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final name = data['name'] ?? 'Unknown';
      final category = data['category'] ?? 'Unknown';
      print('✅ $name - ($category)');
    }
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
