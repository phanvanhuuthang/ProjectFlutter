import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🔍 Đang kiểm tra collections trong Firebase...\n');

  final firestore = FirebaseFirestore.instance;

  // Kiểm tra collection 'attractions'
  print('📂 Collection: attractions');
  try {
    final attractionsSnapshot = await firestore.collection('attractions').get();
    print('   Số lượng: ${attractionsSnapshot.docs.length} documents');
    if (attractionsSnapshot.docs.isNotEmpty) {
      for (var doc in attractionsSnapshot.docs) {
        print('   - ${doc.data()['name']}');
      }
    }
  } catch (e) {
    print('   ❌ Lỗi: $e');
  }

  print('\n📂 Collection: places');
  try {
    final placesSnapshot = await firestore.collection('places').get();
    print('   Số lượng: ${placesSnapshot.docs.length} documents');
    if (placesSnapshot.docs.isNotEmpty) {
      for (var doc in placesSnapshot.docs) {
        print('   - ${doc.data()['name']}');
      }
    }
  } catch (e) {
    print('   ❌ Lỗi: $e');
  }

  // Di chuyển từ 'attractions' sang 'places' nếu cần
  print('\n🔄 Di chuyển dữ liệu từ attractions sang places...');
  try {
    final attractionsSnapshot = await firestore.collection('attractions').get();

    if (attractionsSnapshot.docs.isNotEmpty) {
      final placesRef = firestore.collection('places');

      for (var doc in attractionsSnapshot.docs) {
        final data = doc.data();

        // Kiểm tra xem đã tồn tại trong places chưa
        final existing =
            await placesRef.where('name', isEqualTo: data['name']).get();

        if (existing.docs.isEmpty) {
          await placesRef.add(data);
          print('✅ Đã copy: ${data['name']}');
        } else {
          print('⚠️  Đã tồn tại trong places: ${data['name']}');
        }
      }

      print('\n🎉 Hoàn thành!');
      print(
          '📊 Tổng cộng đã copy: ${attractionsSnapshot.docs.length} địa điểm');
    } else {
      print('⚠️  Collection attractions trống!');
    }
  } catch (e) {
    print('❌ Lỗi khi di chuyển: $e');
  }

  // Kiểm tra lại sau khi di chuyển
  print('\n📊 Kiểm tra lại collection places:');
  try {
    final placesSnapshot = await firestore.collection('places').get();
    print('   Số lượng: ${placesSnapshot.docs.length} documents');
  } catch (e) {
    print('   ❌ Lỗi: $e');
  }
}
