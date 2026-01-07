import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  // Danh sách khách sạn ở Huế với giá thực tế
  final List<Map<String, dynamic>> hotels = [
    // 1. Imperial Hue Hotel
    {
      'name': 'Imperial Hue Hotel',
      'location': 'Huế',
      'address': '8 Hùng Vương, Vĩnh Ninh, Thành phố Huế',
      'phone': '0234 3882 222',
      'rating': 4.6,
      'reviews': 342,
      'price': 950000.0,
      'pricePerNight': 950000.0,
      'imageUrl':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
        'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=800',
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
      ],
      'amenities': [
        'WiFi miễn phí',
        'Hồ bơi',
        'Spa',
        'Nhà hàng',
        'Quầy bar',
        'Phòng gym',
        'Lễ tân 24/7'
      ],
      'description':
          'Khách sạn Imperial Hue tọa lạc ngay trung tâm thành phố, view sông Hương tuyệt đẹp, gần các di tích lịch sử.',
      'latitude': 16.4674,
      'longitude': 107.5905,
      'rooms': [
        {
          'id': 'superior',
          'name': 'Phòng Superior',
          'price': 950000.0,
          'capacity': 2,
          'size': 30,
          'imageUrl':
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
          'bedType': 'Giường đôi King size',
          'description':
              'Phòng Superior 30m² với view thành phố, đầy đủ tiện nghi hiện đại.',
          'availableRooms': 6,
          'amenities': [
            'WiFi miễn phí',
            'Điều hòa',
            'TV',
            'Minibar',
            'Két sắt'
          ],
          'gallery': [
            'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800'
          ],
        },
        {
          'id': 'deluxe',
          'name': 'Phòng Deluxe',
          'price': 1300000.0,
          'capacity': 2,
          'size': 35,
          'imageUrl':
              'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=800',
          'bedType': 'Giường đôi King size',
          'description': 'Phòng Deluxe 35m² với ban công view sông Hương.',
          'availableRooms': 4,
          'amenities': [
            'WiFi miễn phí',
            'Điều hòa',
            'TV',
            'Minibar',
            'Bồn tắm',
            'Ban công'
          ],
          'gallery': [
            'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=800'
          ],
        },
      ],
      'nearbyAttractions': ['Đại Nội Huế', 'Chùa Thiên Mụ'],
      'nearbyFoods': ['Bún bò Huế', 'Cơm hến'],
      'isFavorite': false,
    },

    // 2. Romance Hotel Hue
    {
      'name': 'Romance Hotel Hue',
      'location': 'Huế',
      'address': '16 Nguyễn Thái Học, Vĩnh Ninh, Thành phố Huế',
      'phone': '0234 3936 666',
      'rating': 4.4,
      'reviews': 218,
      'price': 750000.0,
      'pricePerNight': 750000.0,
      'imageUrl':
          'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
        'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
      ],
      'amenities': [
        'WiFi miễn phí',
        'Hồ bơi',
        'Nhà hàng',
        'Bãi đậu xe',
        'Lễ tân 24/7'
      ],
      'description':
          'Romance Hotel nằm gần Đại Nội, không gian lãng mạn, phục vụ chu đáo.',
      'latitude': 16.4692,
      'longitude': 107.5778,
      'rooms': [
        {
          'id': 'standard',
          'name': 'Phòng Standard',
          'price': 750000.0,
          'capacity': 2,
          'size': 25,
          'imageUrl':
              'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
          'bedType': 'Giường đôi',
          'description': 'Phòng Standard 25m² ấm cúng, tiện nghi đầy đủ.',
          'availableRooms': 10,
          'amenities': ['WiFi miễn phí', 'Điều hòa', 'TV', 'Minibar'],
          'gallery': [
            'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800'
          ],
        },
        {
          'id': 'deluxe',
          'name': 'Phòng Deluxe',
          'price': 1100000.0,
          'capacity': 3,
          'size': 32,
          'imageUrl':
              'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
          'bedType': 'Giường đôi + Giường đơn',
          'description': 'Phòng Deluxe 32m² rộng rãi cho gia đình.',
          'availableRooms': 5,
          'amenities': [
            'WiFi miễn phí',
            'Điều hòa',
            'TV',
            'Minibar',
            'Bồn tắm'
          ],
          'gallery': [
            'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800'
          ],
        },
      ],
      'nearbyAttractions': ['Đại Nội Huế', 'Chợ Đông Ba'],
      'nearbyFoods': ['Bánh khoái', 'Nem lụi'],
      'isFavorite': false,
    },

    // 3. Century Riverside Hue
    {
      'name': 'Century Riverside Hue',
      'location': 'Huế',
      'address': '49 Lê Lợi, Vĩnh Ninh, Thành phố Huế',
      'phone': '0234 3823 390',
      'rating': 4.7,
      'reviews': 456,
      'price': 1600000.0,
      'pricePerNight': 1600000.0,
      'imageUrl':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800',
        'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
      ],
      'amenities': [
        'WiFi miễn phí',
        'Hồ bơi vô cực',
        'Spa cao cấp',
        'Nhà hàng',
        'Karaoke',
        'Phòng gym',
        'Lễ tân 24/7'
      ],
      'description':
          'Khách sạn 4 sao bên bờ sông Hương, view tuyệt đẹp, dịch vụ 5 sao.',
      'latitude': 16.4619,
      'longitude': 107.5926,
      'rooms': [
        {
          'id': 'deluxe_river',
          'name': 'Phòng Deluxe View Sông',
          'price': 1600000.0,
          'capacity': 2,
          'size': 38,
          'imageUrl':
              'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800',
          'bedType': 'Giường King size',
          'description':
              'Phòng Deluxe 38m² với ban công view sông Hương tuyệt đẹp.',
          'availableRooms': 7,
          'amenities': [
            'WiFi miễn phí',
            'Điều hòa',
            'TV',
            'Minibar',
            'Bồn tắm',
            'Ban công'
          ],
          'gallery': [
            'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800'
          ],
        },
        {
          'id': 'suite',
          'name': 'Junior Suite',
          'price': 2800000.0,
          'capacity': 3,
          'size': 55,
          'imageUrl':
              'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
          'bedType': 'Giường King + Sofa giường',
          'description': 'Junior Suite 55m² sang trọng với phòng khách riêng.',
          'availableRooms': 3,
          'amenities': [
            'WiFi miễn phí',
            'Điều hòa',
            'TV',
            'Minibar',
            'Bồn tắm Jacuzzi',
            'Phòng khách',
            'Ban công'
          ],
          'gallery': [
            'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800'
          ],
        },
      ],
      'nearbyAttractions': ['Đại Nội Huế', 'Chùa Thiên Mụ', 'Lăng Khải Định'],
      'nearbyFoods': ['Bún bò Huế', 'Bánh bèo'],
      'isFavorite': false,
    },

    // 4. Pilgrimage Village Boutique Resort
    {
      'name': 'Pilgrimage Village Resort',
      'location': 'Huế',
      'address': '130 Minh Mạng, Thuận Thành, Thành phố Huế',
      'phone': '0234 3885 461',
      'rating': 4.8,
      'reviews': 387,
      'price': 2200000.0,
      'pricePerNight': 2200000.0,
      'imageUrl':
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800',
      ],
      'amenities': [
        'WiFi miễn phí',
        'Hồ bơi',
        'Spa',
        'Nhà hàng',
        'Xe đưa đón',
        'Yoga',
        'Lễ tân 24/7'
      ],
      'description':
          'Resort boutique phong cách làng quê Huế, không gian yên tĩnh, gần Lăng Tự Đức.',
      'latitude': 16.4419,
      'longitude': 107.5650,
      'rooms': [
        {
          'id': 'village_room',
          'name': 'Village Room',
          'price': 2200000.0,
          'capacity': 2,
          'size': 40,
          'imageUrl':
              'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
          'bedType': 'Giường King size',
          'description':
              'Phòng Village 40m² kiến trúc truyền thống, sân vườn riêng.',
          'availableRooms': 8,
          'amenities': [
            'WiFi miễn phí',
            'Điều hòa',
            'TV',
            'Minibar',
            'Bồn tắm',
            'Sân vườn riêng'
          ],
          'gallery': [
            'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800'
          ],
        },
        {
          'id': 'pool_villa',
          'name': 'Pool Villa',
          'price': 4500000.0,
          'capacity': 4,
          'size': 80,
          'imageUrl':
              'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800',
          'bedType': '2 Giường King size',
          'description':
              'Villa 80m² với hồ bơi riêng, không gian riêng tư tuyệt đối.',
          'availableRooms': 2,
          'amenities': [
            'WiFi miễn phí',
            'Điều hòa',
            'TV',
            'Minibar',
            'Bồn tắm',
            'Hồ bơi riêng',
            'Vườn riêng'
          ],
          'gallery': [
            'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800'
          ],
        },
      ],
      'nearbyAttractions': ['Lăng Tự Đức', 'Lăng Minh Mạng'],
      'nearbyFoods': ['Bún bò Huế', 'Cơm hến'],
      'isFavorite': false,
    },

    // 5. Moonlight Hotel Hue
    {
      'name': 'Moonlight Hotel Hue',
      'location': 'Huế',
      'address': '20 Phạm Ngũ Lão, Phú Hội, Thành phố Huế',
      'phone': '0234 3846 666',
      'rating': 4.3,
      'reviews': 165,
      'price': 600000.0,
      'pricePerNight': 600000.0,
      'imageUrl':
          'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
      ],
      'amenities': ['WiFi miễn phí', 'Nhà hàng', 'Bãi đậu xe', 'Lễ tân 24/7'],
      'description':
          'Khách sạn giá tốt gần trung tâm, phù hợp cho du khách tiết kiệm.',
      'latitude': 16.4651,
      'longitude': 107.5888,
      'rooms': [
        {
          'id': 'standard',
          'name': 'Phòng Standard',
          'price': 600000.0,
          'capacity': 2,
          'size': 22,
          'imageUrl':
              'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
          'bedType': 'Giường đôi',
          'description': 'Phòng Standard 22m² gọn gàng, sạch sẽ.',
          'availableRooms': 12,
          'amenities': ['WiFi miễn phí', 'Điều hòa', 'TV'],
          'gallery': [
            'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800'
          ],
        },
      ],
      'nearbyAttractions': ['Đại Nội Huế', 'Chợ Đông Ba'],
      'nearbyFoods': ['Bún bò Huế', 'Bánh khoái'],
      'isFavorite': false,
    },
  ];

  try {
    print('🏨 Đang thêm ${hotels.length} khách sạn vào Firebase...\n');

    for (var i = 0; i < hotels.length; i++) {
      final hotelData = hotels[i];
      final docRef = await firestore.collection('hotels').add(hotelData);

      print('✅ [${i + 1}/${hotels.length}] Đã thêm: ${hotelData['name']}');
      print('   Giá: ${hotelData['pricePerNight']} VNĐ/đêm');
      print('   ID: ${docRef.id}\n');
    }

    print('🎉 Hoàn thành! Đã thêm tất cả ${hotels.length} khách sạn.');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
