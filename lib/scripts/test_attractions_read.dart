import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🧪 Test đọc dữ liệu từ Firebase Firestore\n');

  final firestore = FirebaseFirestore.instance;

  print('1️⃣ Test collection "places":');
  try {
    final snapshot = await firestore.collection('places').get();
    print('   ✅ Thành công!');
    print('   📊 Số lượng: ${snapshot.docs.length} documents');

    if (snapshot.docs.isNotEmpty) {
      print('\n   📝 Danh sách:');
      for (var doc in snapshot.docs) {
        final data = doc.data();
        print('   - ${data['name']} (${data['category'] ?? 'N/A'})');
      }
    }
  } catch (e) {
    print('   ❌ Lỗi: $e');
  }

  print('\n2️⃣ Test parse dữ liệu thành Attraction model:');
  try {
    final snapshot = await firestore.collection('places').get();
    int successCount = 0;
    int errorCount = 0;

    for (var doc in snapshot.docs) {
      try {
        final data = doc.data();
        // Kiểm tra các trường bắt buộc
        final name = data['name'] ?? '';
        final category = data['category'] ?? '';
        final description = data['description'] ?? '';
        final imageUrl = data['imageUrl'] ?? '';

        if (name.isNotEmpty) {
          print('   ✅ ${doc.id}: $name');
          successCount++;
        } else {
          print('   ⚠️  ${doc.id}: Missing name');
          errorCount++;
        }
      } catch (e) {
        print('   ❌ ${doc.id}: Error - $e');
        errorCount++;
      }
    }

    print('\n   📊 Kết quả:');
    print('   ✅ Thành công: $successCount');
    print('   ❌ Lỗi: $errorCount');
  } catch (e) {
    print('   ❌ Lỗi chung: $e');
  }

  print('\n✅ Test hoàn tất!');
}
