import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';

void main() async {
  print('\n========================================');
  print('CẬP NHẬT TẤT CẢ HÌNH ẢNH');
  print('========================================\n');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  // Update Places
  print('📍 Đang cập nhật Places images...');
  final placesSnapshot = await firestore.collection('places').get();
  int placesCount = 0;
  for (var doc in placesSnapshot.docs) {
    await doc.reference.update({
      'imageUrl': 'https://picsum.photos/800/600?random=${100 + placesCount}',
    });
    placesCount++;
  }
  print('✓ Đã cập nhật $placesCount places\n');

  // Update Tours
  print('🎫 Đang cập nhật Tours images...');
  final toursSnapshot = await firestore.collection('tours').get();
  int toursCount = 0;
  for (var doc in toursSnapshot.docs) {
    await doc.reference.update({
      'imageUrl': 'https://picsum.photos/800/600?random=${200 + toursCount}',
    });
    toursCount++;
  }
  print('✓ Đã cập nhật $toursCount tours\n');

  // Update Restaurants
  print('🍜 Đang cập nhật Restaurants images...');
  final restaurantsSnapshot = await firestore.collection('restaurants').get();
  int restaurantsCount = 0;
  for (var doc in restaurantsSnapshot.docs) {
    await doc.reference.update({
      'imageUrl':
          'https://picsum.photos/800/600?random=${300 + restaurantsCount}',
    });
    restaurantsCount++;
  }
  print('✓ Đã cập nhật $restaurantsCount restaurants\n');

  print('========================================');
  print('✅ ĐÃ CẬP NHẬT TOÀN BỘ HÌNH ẢNH!');
  print('========================================\n');
  print('Bây giờ hãy hot restart app chính (nhấn R)\n');
}
