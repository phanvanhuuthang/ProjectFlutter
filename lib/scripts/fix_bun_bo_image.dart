import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🔧 Đang cập nhật ảnh món Bún bò Huế...\n');

  final firestore = FirebaseFirestore.instance;
  final foodsRef = firestore.collection('foods');

  // URL ảnh mới từ nhiều nguồn khác nhau để đảm bảo load được
  final bunBoImages = {
    'imageUrl':
        'https://cdn.tgdd.vn/2021/08/CookRecipe/GalleryStep/thanh-pham-1151.jpg',
    'imageUrls': [
      'https://cdn.tgdd.vn/2021/08/CookRecipe/GalleryStep/thanh-pham-1151.jpg',
      'https://vinwonders.com/vi/wp-content/uploads/2023/05/bun-bo-hue-banner.jpg',
      'https://images.foody.vn/res/g100/999093/prof/s280x175/file_restaurant_photo_kwvy_16182-637099825936323767.jpg',
    ]
  };

  try {
    // Tìm món Bún bò Huế
    final snapshot =
        await foodsRef.where('name', isEqualTo: 'Bún bò Huế').limit(1).get();

    if (snapshot.docs.isEmpty) {
      print('❌ Không tìm thấy món Bún bò Huế trong database');
      return;
    }

    final doc = snapshot.docs.first;
    await doc.reference.update(bunBoImages);

    print('✅ Đã cập nhật ảnh cho món Bún bò Huế');
    print('📸 URL mới: ${bunBoImages['imageUrl']}');
    print('\n🎉 Hoàn thành!');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
