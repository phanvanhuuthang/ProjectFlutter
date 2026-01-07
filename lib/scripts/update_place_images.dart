import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🖼️  Đang cập nhật hình ảnh cho các địa điểm...');

  final firestore = FirebaseFirestore.instance;
  final placesRef = firestore.collection('places');

  // Danh sách ảnh cho từng địa điểm - BẠN CÓ THỂ THAY ĐỔI URL Ở ĐÂY
  final placeImages = {
    'Đại Nội Huế': {
      'imageUrl':
          'https://media-cdn-v2.laodong.vn/storage/newsportal/2023/6/27/1209604/352521770_6922050131.jpg',
      'imageUrls': [
        'https://media-cdn-v2.laodong.vn/storage/newsportal/2023/6/27/1209604/352521770_6922050131.jpg',
      ]
    },
    'Lăng Khải Định': {
      'imageUrl':
          'https://vietsuntravel.com/_next/image?url=https%3A%2F%2Fvietsuntravel.com%2Fassets%2Fuploads%2FLang_mo_Khai_Dinh_Kien_truc_bac_nhat_A_Au_b3a371c5c1.png&w=3840&q=75',
      'imageUrls': [
        'https://vietsuntravel.com/_next/image?url=https%3A%2F%2Fvietsuntravel.com%2Fassets%2Fuploads%2FLang_mo_Khai_Dinh_Kien_truc_bac_nhat_A_Au_b3a371c5c1.png&w=3840&q=75',
      ]
    },
    'Lăng Tự Đức': {
      'imageUrl':
          'https://hue.gov.vn/Portals/0/Medias/Nam2022/T7/anhlangtuduc.jpg',
      'imageUrls': [
        'https://hue.gov.vn/Portals/0/Medias/Nam2022/T7/anhlangtuduc.jpg',
      ]
    },
    'Chùa Thiên Mụ': {
      'imageUrl':
          'https://datviettour.com.vn/uploads/images/tin-tuc-SEO/mien-trung/hue/noi-dung/chua-thien-mu-1.jpeg',
      'imageUrls': [
        'https://datviettour.com.vn/uploads/images/tin-tuc-SEO/mien-trung/hue/noi-dung/chua-thien-mu-1.jpeg',
      ]
    },
    'Cầu Trường Tiền': {
      'imageUrl':
          'https://vcdn1-dulich.vnecdn.net/2020/08/13/dsc-0789-01-1-jpeg-1597319171-8134-1597319287.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=fZQDyBUsRZ8NhsgFYvYTGg',
      'imageUrls': [
        'https://vcdn1-dulich.vnecdn.net/2020/08/13/dsc-0789-01-1-jpeg-1597319171-8134-1597319287.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=fZQDyBUsRZ8NhsgFYvYTGg',
      ]
    },
    'Chợ Đông Ba': {
      'imageUrl':
          'https://huetourism.gov.vn/Portals/0/Medias/Nam2018/T6/Anh-1.jpg',
      'imageUrls': [
        'https://huetourism.gov.vn/Portals/0/Medias/Nam2018/T6/Anh-1.jpg',
      ]
    },
    'Vườn quốc gia Bạch Mã': {
      'imageUrl':
          'https://api.sovaba.travel/uploads/sm_vuon_quoc_gia_bach_ma_ec2642a14c.jpg',
      'imageUrls': [
        'https://api.sovaba.travel/uploads/sm_vuon_quoc_gia_bach_ma_ec2642a14c.jpg',
      ]
    },
    'Đồi Vọng Cảnh': {
      'imageUrl': 'https://cdn3.ivivu.com/2022/10/doi-vong-canh-ivivu-9.jpg',
      'imageUrls': [
        'https://cdn3.ivivu.com/2022/10/doi-vong-canh-ivivu-9.jpg',
      ]
    },
    'Chùa Huyền Không Sơn Thượng': {
      'imageUrl':
          'https://tourhue.vn/wp-content/uploads/2024/07/chua-huyen-khong-son-thuong-hue-2.jpg',
      'imageUrls': [
        'https://tourhue.vn/wp-content/uploads/2024/07/chua-huyen-khong-son-thuong-hue-2.jpg',
      ]
    },
    'Sông Hương': {
      'imageUrl':
          'https://ik.imagekit.io/tvlk/blog/2025/03/song-huong-1-1024x682.jpeg?tr=q-70,c-at_max,w-1000,h-600',
      'imageUrls': [
        'https://ik.imagekit.io/tvlk/blog/2025/03/song-huong-1-1024x682.jpeg?tr=q-70,c-at_max,w-1000,h-600',
      ]
    },
    'Bãi biển Lăng Cô': {
      'imageUrl':
          'https://ik.imagekit.io/tvlk/blog/2023/08/bien-lang-co-4.jpg?tr=q-70,c-at_max,w-1000,h-600',
      'imageUrls': [
        'https://ik.imagekit.io/tvlk/blog/2023/08/bien-lang-co-4.jpg?tr=q-70,c-at_max,w-1000,h-600',
      ]
    },
    'Hồ Thủy Tiên': {
      'imageUrl':
          'https://mia.vn/media/uploads/blog-du-lich/cong-vien-ho-thuy-tien-cong-vien-nuoc-mang-ve-dep-day-ma-mi-tai-hue-02-1637899062.jpg',
      'imageUrls': [
        'https://mia.vn/media/uploads/blog-du-lich/cong-vien-ho-thuy-tien-cong-vien-nuoc-mang-ve-dep-day-ma-mi-tai-hue-02-1637899062.jpg',
      ]
    },
    'Lăng Minh Mạng': {
      'imageUrl':
          'https://upload.wikimedia.org/wikipedia/commons/a/a2/L%C4%83ng_Minh_M%E1%BA%A1ng_-_Minh_L%C3%A2u_%282024%29_-_img_02.jpg',
      'imageUrls': [
        'https://upload.wikimedia.org/wikipedia/commons/a/a2/L%C4%83ng_Minh_M%E1%BA%A1ng_-_Minh_L%C3%A2u_%282024%29_-_img_02.jpg',
      ]
    },
    'Bãi biển Thuận An': {
      'imageUrl':
          'https://owa.bestprice.vn/images/destinations/uploads/bai-bien-thuan-an-600f92ff6a358.jpg',
      'imageUrls': [
        'https://owa.bestprice.vn/images/destinations/uploads/bai-bien-thuan-an-600f92ff6a358.jpg',
      ]
    },
    'Làng hương Thủy Xuân': {
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrhyyH4RmXpa2q-YuTmWDByoopIMgW3JjI2Q&s',
      'imageUrls': [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrhyyH4RmXpa2q-YuTmWDByoopIMgW3JjI2Q&s',
      ]
    },
    'Vườn Quốc Gia Bạch Mã': {
      'imageUrl':
          'https://cdn2.tuoitre.vn/thumb_w/1200/471584752817336320/2025/4/18/vuon-quoc-gia-bach-ma-1-17449440681092118118088-96-0-1121-1958-crop-17449442484631672311069.jpg',
      'imageUrls': [
        'https://cdn2.tuoitre.vn/thumb_w/1200/471584752817336320/2025/4/18/vuon-quoc-gia-bach-ma-1-17449440681092118118088-96-0-1121-1958-crop-17449442484631672311069.jpg',
      ]
    },
    'Đền Hòn Chén': {
      'imageUrl':
          'https://images.unsplash.com/photo-1548013146-72479768bada?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1548013146-72479768bada?w=800',
      ]
    },
    'Hồ Thuỷ Tiên': {
      'imageUrl':
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
      ]
    },
    // Thêm các địa điểm khác tại đây...
  };

  try {
    final snapshot = await placesRef.get();
    print('📊 Tìm thấy ${snapshot.docs.length} địa điểm\n');

    int updated = 0;
    int notFound = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final name = data['name'] as String;

      if (placeImages.containsKey(name)) {
        final images = placeImages[name]!;
        await doc.reference.update({
          'imageUrl': images['imageUrl'],
          'imageUrls': images['imageUrls'],
        });
        print('✅ $name: Đã cập nhật hình ảnh');
        updated++;
      } else {
        print('⚠️  $name: Chưa có trong danh sách');
        notFound++;
      }
    }

    print('\n🎉 Hoàn thành!');
    print('✅ Đã cập nhật: $updated địa điểm');
    print('⚠️  Chưa cập nhật: $notFound địa điểm');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
