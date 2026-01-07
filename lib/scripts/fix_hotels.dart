import 'package:firebase_core/firebase_core.dart';
import 'package:hue_travel_app/firebase_options.dart';
import 'package:hue_travel_app/services/seed_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Script để xóa hotels cũ và seed lại
void main() async {
  print('========================================');
  print('SỬA LỖI HOTELS DATA');
  print('========================================');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  try {
    // Xóa hotels cũ
    print('🗑️  Đang xóa hotels cũ...');
    final snapshot = await firestore.collection('hotels').get();
    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
    print('✓ Đã xóa ${snapshot.docs.length} hotels');

    // Seed lại hotels
    print('\n📝 Đang seed hotels mới...');
    final seedData = SeedData();
    await seedData.seedHotels();
    print('✓ Đã seed hotels thành công!');

    print('\n========================================');
    print('✅ HOÀN THÀNH!');
    print('========================================');
  } catch (e) {
    print('\n❌ LỖI: $e');
  }
}
