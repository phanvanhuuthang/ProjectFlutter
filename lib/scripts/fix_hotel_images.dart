import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🖼️  Đang cập nhật hình ảnh cho các khách sạn...');

  final firestore = FirebaseFirestore.instance;
  final hotelsRef = firestore.collection('hotels');

  // URL hình ảnh khách sạn thực từ Unsplash
  final hotelImages = {
    'Eldora Hotel Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
        'https://images.unsplash.com/photo-1591088398332-8a7791972843?w=800',
      ]
    },
    'Imperial Hue Hotel': {
      'imageUrl':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800',
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800',
      ]
    },
    'Romance Hotel Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
        'https://images.unsplash.com/photo-1584132967334-10e028bd69f7?w=800',
      ]
    },
    'Century Riverside Hotel Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1568084680786-a84f91d1153c?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1568084680786-a84f91d1153c?w=800',
        'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
        'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
      ]
    },
    'Pilgrimage Village Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1587985064135-0366536eab42?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1587985064135-0366536eab42?w=800',
        'https://images.unsplash.com/photo-1596701062351-8c2c14d1fdd0?w=800',
        'https://images.unsplash.com/photo-1601918774946-25832a4be0d6?w=800',
      ]
    },
    'Moonlight Hotel Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1455587734955-081b22074882?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1455587734955-081b22074882?w=800',
        'https://images.unsplash.com/photo-1549294413-26f195200c16?w=800',
        'https://images.unsplash.com/photo-1611048267451-e6ed903d4a38?w=800',
      ]
    },
    'La Residence Hue Hotel & Spa': {
      'imageUrl':
          'https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=800',
        'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=800',
        'https://images.unsplash.com/photo-1596178060810-7d4d3a86f5e3?w=800',
      ]
    },
    'Azerai La Residence Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1584132915807-fd1f5fbc078f?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1584132915807-fd1f5fbc078f?w=800',
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
      ]
    },
    'Vedana Lagoon Resort & Spa': {
      'imageUrl':
          'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
      ]
    },
    'Indochine Palace': {
      'imageUrl':
          'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
        'https://images.unsplash.com/photo-1549294413-26f195200c16?w=800',
        'https://images.unsplash.com/photo-1611048267451-e6ed903d4a38?w=800',
      ]
    },
    'Indochine Palace Hotel': {
      'imageUrl':
          'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
        'https://images.unsplash.com/photo-1549294413-26f195200c16?w=800',
        'https://images.unsplash.com/photo-1611048267451-e6ed903d4a38?w=800',
      ]
    },
    'Cherry Hotel Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1584132915807-fd1f5fbc078f?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1584132915807-fd1f5fbc078f?w=800',
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
      ]
    },
    'Century Riverside Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1568084680786-a84f91d1153c?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1568084680786-a84f91d1153c?w=800',
        'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
        'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
      ]
    },
    'Hue Serene Palace Hotel': {
      'imageUrl':
          'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
      ]
    },
    'Azura Hotel Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=800',
        'https://images.unsplash.com/photo-1596178060810-7d4d3a86f5e3?w=800',
        'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=800',
      ]
    },
    'Jade Hotel Hue': {
      'imageUrl':
          'https://images.unsplash.com/photo-1596701062351-8c2c14d1fdd0?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1596701062351-8c2c14d1fdd0?w=800',
        'https://images.unsplash.com/photo-1601918774946-25832a4be0d6?w=800',
        'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800',
      ]
    },
    'Pilgrimage Village Resort': {
      'imageUrl':
          'https://images.unsplash.com/photo-1587985064135-0366536eab42?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1587985064135-0366536eab42?w=800',
        'https://images.unsplash.com/photo-1596701062351-8c2c14d1fdd0?w=800',
        'https://images.unsplash.com/photo-1601918774946-25832a4be0d6?w=800',
      ]
    },
    'Pilgrimage Village Boutique Resort & Spa': {
      'imageUrl':
          'https://images.unsplash.com/photo-1587985064135-0366536eab42?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1587985064135-0366536eab42?w=800',
        'https://images.unsplash.com/photo-1596701062351-8c2c14d1fdd0?w=800',
        'https://images.unsplash.com/photo-1601918774946-25832a4be0d6?w=800',
      ]
    },
  };

  try {
    final snapshot = await hotelsRef.get();
    print('📊 Tìm thấy ${snapshot.docs.length} khách sạn');

    int updated = 0;
    int notFound = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final name = data['name'] as String;

      if (hotelImages.containsKey(name)) {
        final images = hotelImages[name]!;
        await doc.reference.update({
          'imageUrl': images['imageUrl'],
          'imageUrls': images['imageUrls'],
        });
        print('✅ $name: Đã cập nhật hình ảnh');
        updated++;
      } else {
        // Sử dụng hình ảnh mặc định cho khách sạn không có trong danh sách
        await doc.reference.update({
          'imageUrl':
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
          'imageUrls': [
            'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
            'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
            'https://images.unsplash.com/photo-1591088398332-8a7791972843?w=800',
          ],
        });
        print('⚠️  $name: Không tìm thấy trong danh sách, dùng ảnh mặc định');
        notFound++;
      }
    }

    print('\n🎉 Hoàn thành!');
    print('✅ Đã cập nhật: $updated khách sạn');
    print('⚠️  Dùng ảnh mặc định: $notFound khách sạn');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
