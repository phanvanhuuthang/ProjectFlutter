import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🎉 Đang thêm dữ liệu sự kiện mẫu với địa chỉ...\n');

  final firestore = FirebaseFirestore.instance;
  final eventsRef = firestore.collection('events');

  final events = [
    {
      'name': 'Festival Huế',
      'category': 'Lễ hội',
      'description':
          'Lễ hội văn hóa quốc tế lớn nhất miền Trung, tổ chức 2 năm một lần với nhiều hoạt động đa dạng',
      'imageUrl':
          'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?w=800&q=80'
      ],
      'rating': 4.8,
      'reviews': 2500,
      'price': 'Miễn phí - 500,000đ',
      'startDate': Timestamp.fromDate(DateTime(2026, 6, 10)),
      'endDate': Timestamp.fromDate(DateTime(2026, 6, 18)),
      'location': 'Khu vực Đại Nội Huế và các di tích lịch sử, thành phố Huế',
      'organizer': 'UBND tỉnh Thừa Thiên Huế',
      'highlights': [
        'Đêm hoàng cung Huế',
        'Lễ hội áo dài',
        'Cuộc thi pháo hoa quốc tế',
        'Triển lãm văn hóa truyền thống'
      ],
      'schedule': 'Từ 10/6 đến 18/6/2026',
      'tips': 'Đặt chỗ trước vì rất đông khách tham quan',
    },
    {
      'name': 'Lễ hội Áo dài',
      'category': 'Văn hóa',
      'description':
          'Sự kiện giới thiệu vẻ đẹp của trang phục truyền thống Việt Nam với những màn trình diễn ấn tượng',
      'imageUrl':
          'https://images.unsplash.com/photo-1554072675-66db59dba46f?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1554072675-66db59dba46f?w=800&q=80'
      ],
      'rating': 4.6,
      'reviews': 1200,
      'price': 'Miễn phí',
      'startDate': Timestamp.fromDate(DateTime(2026, 3, 15)),
      'endDate': Timestamp.fromDate(DateTime(2026, 3, 17)),
      'location': 'Đường Lê Lợi và bờ sông Hương, thành phố Huế',
      'organizer': 'Sở Văn hóa và Thể thao Huế',
      'highlights': [
        'Trình diễn áo dài truyền thống',
        'Cuộc thi thiết kế áo dài',
        'Gian hàng trưng bày áo dài các triều đại',
        'Chụp ảnh với trang phục áo dài'
      ],
      'schedule': 'Từ 15/3 đến 17/3/2026',
      'tips': 'Nên mặc áo dài để hòa vào không khí sự kiện',
    },
    {
      'name': 'Đêm hoàng cung',
      'category': 'Nghệ thuật',
      'description':
          'Chương trình biểu diễn nghệ thuật tái hiện cuộc sống cung đình Huế xưa với âm nhạc và múa',
      'imageUrl':
          'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=800&q=80'
      ],
      'rating': 4.7,
      'reviews': 1800,
      'price': '200,000đ - 500,000đ',
      'startDate': Timestamp.fromDate(DateTime(2026, 4, 20)),
      'endDate': Timestamp.fromDate(DateTime(2026, 4, 20)),
      'location':
          'Đại Nội Huế, đường 23 tháng 8, phường Thuận Hòa, thành phố Huế',
      'organizer': 'Trung tâm Bảo tồn Di tích Huế',
      'highlights': [
        'Múa cung đình',
        'Nhạc cung đình Huế',
        'Trình diễn trang phục triều đại',
        'Chiếu sáng Đại Nội lung linh'
      ],
      'schedule': 'Tối 20/4/2026',
      'tips': 'Nên đến sớm để có chỗ ngồi đẹp',
    },
    {
      'name': 'Tour Photography Huế - Săn Ảnh Đẹp',
      'category': 'Tour',
      'description':
          'Tour dành riêng cho người yêu nhiếp ảnh, đưa bạn đến các địa điểm đẹp nhất của Huế vào những thời điểm vàng',
      'imageUrl':
          'https://images.unsplash.com/photo-1542038784456-1ea8e935640e?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1542038784456-1ea8e935640e?w=800&q=80'
      ],
      'rating': 4.9,
      'reviews': 450,
      'price': '900,000đ/người',
      'startDate': Timestamp.fromDate(DateTime(2026, 1, 4)),
      'endDate': Timestamp.fromDate(DateTime(2026, 1, 4)),
      'location':
          'Khởi hành từ Đại Nội Huế, đường 23 tháng 8, phường Thuận Hòa',
      'organizer': 'Huế Photography Club',
      'highlights': [
        'Chụp Đại Nội lúc bình minh',
        'Lăng tẩm vào giờ vàng',
        'Sông Hương hoàng hôn',
        'Hướng dẫn bởi nhiếp ảnh gia chuyên nghiệp'
      ],
      'schedule': 'Khởi hành 4h30 sáng',
      'tips': 'Mang theo máy ảnh, ống kính góc rộng và tripod nếu có',
    },
  ];

  try {
    for (var event in events) {
      await eventsRef.add(event);
      print('✅ Đã thêm: ${event['name']}');
    }
    print('\n🎉 Hoàn thành! Đã thêm ${events.length} sự kiện');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
