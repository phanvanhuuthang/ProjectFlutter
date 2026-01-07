import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🗑️  Đang xóa Nhà hát Lệ Thanh Tông...');

  final firestore = FirebaseFirestore.instance;
  final placesRef = firestore.collection('places');

  try {
    final snapshot =
        await placesRef.where('name', isEqualTo: 'Nhà hát Lệ Thanh Tông').get();

    if (snapshot.docs.isEmpty) {
      print('⚠️  Không tìm thấy Nhà hát Lệ Thanh Tông');
      return;
    }

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
      print('✅ Đã xóa: ${doc.data()['name']}');
    }

    print('\n🎉 Hoàn thành!');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
