import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import '../services/seed_data.dart';

void main() async {
  print('\n========================================');
  print('SEED TẤT CẢ DỮ LIỆU');
  print('========================================\n');

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;
  final seedData = SeedData();

  // 1. Seed Places (Địa điểm)
  print('📍 Đang seed Places...');
  final placesSnapshot = await firestore.collection('places').get();
  for (var doc in placesSnapshot.docs) {
    await doc.reference.delete();
  }
  await seedData.seedPlaces();
  print('✓ Đã seed ${placesSnapshot.docs.length} places\n');

  // 2. Seed Tours (Sự kiện/Tours)
  print('🎫 Đang seed Tours...');
  final toursSnapshot = await firestore.collection('tours').get();
  for (var doc in toursSnapshot.docs) {
    await doc.reference.delete();
  }
  await seedData.seedTours();
  print('✓ Đã seed ${toursSnapshot.docs.length} tours\n');

  // 3. Seed Restaurants (Ẩm thực)
  print('🍜 Đang seed Restaurants...');
  final restaurantsSnapshot = await firestore.collection('restaurants').get();
  for (var doc in restaurantsSnapshot.docs) {
    await doc.reference.delete();
  }
  await seedData.seedRestaurants();
  print('✓ Đã seed ${restaurantsSnapshot.docs.length} restaurants\n');

  print('========================================');
  print('✅ ĐÃ SEED TOÀN BỘ DỮ LIỆU!');
  print('========================================\n');
  print('Bây giờ hãy hot restart app chính (nhấn R)\n');
}
