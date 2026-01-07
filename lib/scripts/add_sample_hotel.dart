import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  // Khách sạn mẫu - Eldora Hotel Hue
  final hotelData = {
    'name': 'Eldora Hotel Hue',
    'location': 'Huế',
    'address': '6 Nguyễn Lương Bằng, Phú Hội, Thành phố Huế, Thừa Thiên Huế',
    'phone': '0234 3939 777',
    'rating': 4.5,
    'reviews': 256,
    'price': 850000.0,
    'pricePerNight': 850000.0,
    'imageUrl':
        'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678901.jpg?k=1234567890',
    'imageUrls': [
      'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678901.jpg?k=1234567890',
      'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678902.jpg?k=1234567891',
      'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678903.jpg?k=1234567892',
      'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678904.jpg?k=1234567893',
    ],
    'amenities': [
      'WiFi miễn phí',
      'Hồ bơi ngoài trời',
      'Bãi đậu xe miễn phí',
      'Nhà hàng',
      'Quầy bar',
      'Phòng gym',
      'Dịch vụ spa',
      'Phòng họp',
      'Dịch vụ giặt là',
      'Lễ tân 24/7',
      'Điều hòa',
      'Minibar',
    ],
    'description': 'Eldora Hotel Hue là khách sạn 4 sao hiện đại nằm ở vị trí trung tâm thành phố Huế, '
        'cách Đại Nội chỉ 2km. Khách sạn có thiết kế sang trọng kết hợp giữa nét đẹp truyền thống và hiện đại.\n\n'
        'Các phòng được trang bị đầy đủ tiện nghi với nội thất cao cấp, view sông Hương thơ mộng. '
        'Hồ bơi vô cực trên tầng thượng mang đến không gian thư giãn tuyệt vời với tầm nhìn toàn cảnh thành phố.\n\n'
        'Nhà hàng phục vụ các món ăn Huế truyền thống và ẩm thực quốc tế. '
        'Đội ngũ nhân viên thân thiện, chuyên nghiệp luôn sẵn sàng phục vụ 24/7.',
    'latitude': 16.4637,
    'longitude': 107.5909,
    'rooms': [
      {
        'id': 'deluxe',
        'name': 'Phòng Deluxe',
        'price': 850000.0,
        'capacity': 2,
        'size': 28,
        'imageUrl':
            'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678901.jpg?k=1234567890',
        'bedType': 'Giường đôi hoặc 2 giường đơn',
        'description':
            'Phòng Deluxe rộng 28m² với thiết kế hiện đại, trang bị đầy đủ tiện nghi cao cấp. Phù hợp cho 2 người.',
        'availableRooms': 8,
        'amenities': [
          'WiFi miễn phí',
          'Điều hòa',
          'TV màn hình phẳng',
          'Minibar',
          'Két sắt',
          'Phòng tắm riêng',
        ],
        'gallery': [
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678901.jpg?k=1234567890',
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678902.jpg?k=1234567891',
        ],
      },
      {
        'id': 'superior',
        'name': 'Phòng Superior',
        'price': 1200000.0,
        'capacity': 2,
        'size': 35,
        'imageUrl':
            'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678902.jpg?k=1234567891',
        'bedType': 'Giường đôi King size',
        'description':
            'Phòng Superior 35m² với ban công view sông Hương tuyệt đẹp, bồn tắm riêng và các tiện nghi cao cấp.',
        'availableRooms': 5,
        'amenities': [
          'WiFi miễn phí',
          'Điều hòa',
          'TV màn hình phẳng',
          'Minibar',
          'Két sắt',
          'Bồn tắm',
          'Ban công',
        ],
        'gallery': [
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678902.jpg?k=1234567891',
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678903.jpg?k=1234567892',
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678904.jpg?k=1234567893',
        ],
      },
      {
        'id': 'suite',
        'name': 'Phòng Suite',
        'price': 2500000.0,
        'capacity': 4,
        'size': 65,
        'imageUrl':
            'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678903.jpg?k=1234567892',
        'bedType': 'Giường King + Sofa giường',
        'description':
            'Suite sang trọng 65m² với phòng khách riêng, bồn tắm Jacuzzi, ban công lớn view sông Hương và đầy đủ tiện nghi 5 sao.',
        'availableRooms': 2,
        'amenities': [
          'WiFi miễn phí',
          'Điều hòa',
          'TV màn hình phẳng',
          'Minibar',
          'Két sắt',
          'Bồn tắm Jacuzzi',
          'Phòng khách',
          'Ban công',
          'Máy pha cà phê',
        ],
        'gallery': [
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678903.jpg?k=1234567892',
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678904.jpg?k=1234567893',
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678901.jpg?k=1234567890',
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/235678902.jpg?k=1234567891',
        ],
      },
    ],
    'nearbyAttractions': [
      'Đại Nội Huế',
      'Chùa Thiên Mụ',
      'Lăng Khải Định',
      'Lăng Minh Mạng',
      'Chợ Đông Ba',
    ],
    'nearbyFoods': [
      'Bún bò Huế',
      'Cơm hến',
      'Bánh khoái',
      'Nem lụi',
      'Chè Huế',
    ],
    'isFavorite': false,
  };

  try {
    print('Đang thêm khách sạn vào Firebase...');

    final docRef = await firestore.collection('hotels').add(hotelData);

    print('✅ Đã thêm khách sạn thành công!');
    print('ID: ${docRef.id}');
    print('Tên: ${hotelData['name']}');
    print('Địa chỉ: ${hotelData['address']}');
    print('Giá: ${hotelData['pricePerNight']} VNĐ/đêm');
  } catch (e) {
    print('❌ Lỗi khi thêm khách sạn: $e');
  }
}
