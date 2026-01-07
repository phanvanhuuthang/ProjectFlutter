import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  print('🔍 Kiểm tra TẤT CẢ món ăn trong Firebase...\n');

  final foodsSnapshot = await firestore.collection('foods').get();

  print('📊 Tìm thấy ${foodsSnapshot.docs.length} món ăn:\n');

  for (var doc in foodsSnapshot.docs) {
    final data = doc.data();
    final name = data['name'] ?? 'N/A';
    final bestPlaces = data['bestPlaces'] as List? ?? [];

    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print('🍜 Tên: "$name"');
    print('   ID: ${doc.id}');

    if (bestPlaces.isEmpty) {
      print('   ⚠️ KHÔNG CÓ bestPlaces!');
    } else {
      final place = bestPlaces[0] as Map<String, dynamic>;
      final address = place['address'] ?? 'N/A';
      print('   📍 Địa chỉ: $address');
    }
    print('');
  }

  print('✅ Hoàn thành!');
}
