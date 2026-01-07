import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🔍 Kiểm tra địa chỉ trong Firebase...\n');

  // Lấy tất cả foods
  final foodsSnapshot = await firestore.collection('foods').get();

  print('📊 Tìm thấy ${foodsSnapshot.docs.length} món ăn:\n');

  for (var doc in foodsSnapshot.docs) {
    final data = doc.data();
    final name = data['name'] ?? 'N/A';
    final bestPlaces = data['bestPlaces'] as List? ?? [];

    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('🍜 ${name}');

    if (bestPlaces.isEmpty) {
      print('   ⚠️ Không có bestPlaces!');
    } else {
      print('   📍 Số lượng bestPlaces: ${bestPlaces.length}');
      for (var i = 0; i < bestPlaces.length; i++) {
        final place = bestPlaces[i] as Map<String, dynamic>;
        final address = place['address'] ?? 'N/A';
        final placeName = place['name'] ?? 'N/A';
        print('   ${i + 1}. $placeName');
        print('      Địa chỉ: $address');
      }
    }
    print('');
  }

  print('✅ Hoàn thành!');
}
