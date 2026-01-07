import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🏛️ Đang thêm các địa điểm du lịch Huế...');

  final firestore = FirebaseFirestore.instance;
  final attractionsRef = firestore.collection('attractions');

  // Danh sách các địa điểm du lịch nổi tiếng ở Huế
  final attractions = [
    {
      'name': 'Đại Nội Huế',
      'category': 'Di tích lịch sử',
      'description':
          'Quần thể di tích cố đô Huế là Di sản Văn hóa Thế giới được UNESCO công nhận năm 1993. Đại Nội Huế là nơi sinh sống và làm việc của các vua triều Nguyễn, với kiến trúc cung điện tráng lệ, hệ thống thành quách kiên cố.',
      'imageUrl':
          'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800',
        'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=800',
        'https://images.unsplash.com/photo-1604999565976-8913ad2ddb7c?w=800',
      ],
      'rating': 4.8,
      'reviews': 2850,
      'price': 200000,
      'entryFee': 200000,
      'openTime': '7:00 - 17:30',
      'openingHours': '7:00 - 17:30 (cả tuần)',
      'duration': '2-3 giờ',
      'bestTime': 'Buổi sáng sớm hoặc chiều mát',
      'latitude': 16.4675,
      'longitude': 107.5776,
      'address': 'Đường 23/8, Phường Thuận Thành, TP. Huế',
      'highlights': [
        'Ngọ Môn - cổng chính tráng lệ',
        'Điện Thái Hòa - điện chính điện',
        'Thế Miếu - nơi thờ các vua',
        'Thư Viện Hoàng gia',
      ],
      'tips':
          'Nên đi vào buổi sáng để tránh nóng, mặc trang phục lịch sự khi tham quan khu vực đền miếu.',
      'nearbyHotels': [],
    },
    {
      'name': 'Lăng Khải Định',
      'category': 'Lăng tẩm',
      'description':
          'Lăng Khải Định là công trình kiến trúc độc đáo, kết hợp giữa phương Đông và phương Tây. Được xây dựng từ 1920-1931, lăng nổi bật với những chi tiết trang trí bằng sành sứ và kính màu rực rỡ.',
      'imageUrl':
          'https://images.unsplash.com/photo-1592364395653-83e648b20cc2?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1592364395653-83e648b20cc2?w=800',
        'https://images.unsplash.com/photo-1604999565976-8913ad2ddb7c?w=800',
        'https://images.unsplash.com/photo-1565967511849-76a60a516170?w=800',
      ],
      'rating': 4.7,
      'reviews': 1920,
      'price': 150000,
      'entryFee': 150000,
      'openTime': '7:00 - 17:00',
      'openingHours': '7:00 - 17:00 (cả tuần)',
      'duration': '1-1.5 giờ',
      'bestTime': 'Buổi sáng hoặc chiều tà',
      'latitude': 16.4434,
      'longitude': 107.5944,
      'address': 'Thôn Châu Chữ, Thủy Bằng, Hương Thủy, Huế',
      'highlights': [
        'Kiến trúc Đông Tây kết hợp',
        'Trang trí sành sứ tinh xảo',
        'Tượng đồng vua Khải Định',
        'Cảnh quan đẹp mắt',
      ],
      'tips': 'Mang theo nước uống, đi giày thoải mái vì có nhiều bậc thang.',
      'nearbyHotels': [],
    },
    {
      'name': 'Lăng Tự Đức',
      'category': 'Lăng tẩm',
      'description':
          'Lăng Tự Đức là lăng hoàng đế có kiến trúc đẹp nhất trong các lăng tẩm triều Nguyễn. Nằm giữa không gian xanh mát, yên tĩnh, lăng được thiết kế như một khu vườn thơ mộng với hồ sen, điện, đài, lầu, các.',
      'imageUrl':
          'https://images.unsplash.com/photo-1598684486936-f93626935f2e?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1598684486936-f93626935f2e?w=800',
        'https://images.unsplash.com/photo-1565967511849-76a60a516170?w=800',
        'https://images.unsplash.com/photo-1604999565976-8913ad2ddb7c?w=800',
      ],
      'rating': 4.9,
      'reviews': 2150,
      'price': 150000,
      'entryFee': 150000,
      'openTime': '7:00 - 17:00',
      'openingHours': '7:00 - 17:00 (cả tuần)',
      'duration': '1.5-2 giờ',
      'bestTime': 'Buổi sáng để ngắm cảnh yên tĩnh',
      'latitude': 16.4254,
      'longitude': 107.5521,
      'address': 'Thôn Dương Xuân Thượng, Thủy Xuân, Huế',
      'highlights': [
        'Hồ Lưu Khiếm thơ mộng',
        'Điện Hòa Khiêm',
        'Khu vườn xanh mát',
        'Kiến trúc hài hòa với thiên nhiên',
      ],
      'tips':
          'Địa điểm lý tưởng để chụp ảnh, nên đi vào buổi sáng sớm khi vắng người.',
      'nearbyHotels': [],
    },
    {
      'name': 'Chùa Thiên Mụ',
      'category': 'Di tích lịch sử',
      'description':
          'Chùa Thiên Mụ là ngôi chùa cổ nhất ở Huế, được xây dựng năm 1601. Nằm trên đồi Hà Khê bên bờ sông Hương, chùa nổi tiếng với tháp Phước Duyên 7 tầng - biểu tượng của cố đô Huế.',
      'imageUrl':
          'https://images.unsplash.com/photo-1565008576549-57569a49371d?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1565008576549-57569a49371d?w=800',
        'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=800',
        'https://images.unsplash.com/photo-1604999565976-8913ad2ddb7c?w=800',
      ],
      'rating': 4.8,
      'reviews': 3240,
      'price': 0,
      'entryFee': 0,
      'openTime': '6:00 - 18:00',
      'openingHours': '6:00 - 18:00 (cả tuần)',
      'duration': '45 phút - 1 giờ',
      'bestTime': 'Buổi sáng sớm hoặc chiều tà',
      'latitude': 16.4534,
      'longitude': 107.5465,
      'address': 'Huyện Kim Long, Huế',
      'highlights': [
        'Tháp Phước Duyên 7 tầng',
        'Cảnh sông Hương thơ mộng',
        'Không gian yên tĩnh, thanh tịnh',
        'Chiếc xe Austin của sư Thích Quảng Đức',
      ],
      'tips': 'Miễn phí tham quan, nên ăn mặc lịch sự khi vào chùa.',
      'nearbyHotels': [],
    },
    {
      'name': 'Đồi Vọng Cảnh',
      'category': 'Nhà hàng cao cấp',
      'description':
          'Đồi Vọng Cảnh là địa điểm ngắm toàn cảnh Huế đẹp nhất, nơi có view nhìn ra sông Hương và Đại Nội. Đặc biệt đẹp vào lúc hoàng hôn và khi đèn thắp sáng.',
      'imageUrl':
          'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
        'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=800',
        'https://images.unsplash.com/photo-1604999565976-8913ad2ddb7c?w=800',
      ],
      'rating': 4.6,
      'reviews': 1580,
      'price': 0,
      'entryFee': 0,
      'openTime': '6:00 - 22:00',
      'openingHours': '6:00 - 22:00 (cả tuần)',
      'duration': '30 phút - 1 giờ',
      'bestTime': 'Hoàng hôn (17:00-18:00)',
      'latitude': 16.4637,
      'longitude': 107.5853,
      'address': 'Đường Lê Lợi, TP. Huế',
      'highlights': [
        'Toàn cảnh Đại Nội và sông Hương',
        'Hoàng hôn tuyệt đẹp',
        'Đèn thành phố lung linh về đêm',
        'Không khí mát mẻ',
      ],
      'tips': 'Miễn phí, nên đến lúc hoàng hôn để có ảnh đẹp nhất.',
      'nearbyHotels': [],
    },
    {
      'name': 'Cầu Trường Tiền',
      'category': 'Di tích lịch sử',
      'description':
          'Cầu Trường Tiền được xây dựng năm 1897, là biểu tượng của Huế. Cầu bắc qua sông Hương, nối bờ Nam với bờ Bắc, đẹp lung linh khi lên đèn về đêm.',
      'imageUrl':
          'https://images.unsplash.com/photo-1624623277309-167f2f6f7c5d?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1624623277309-167f2f6f7c5d?w=800',
        'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=800',
        'https://images.unsplash.com/photo-1604999565976-8913ad2ddb7c?w=800',
      ],
      'rating': 4.7,
      'reviews': 2890,
      'price': 0,
      'entryFee': 0,
      'openTime': '24/7',
      'openingHours': 'Mở cửa suốt ngày đêm',
      'duration': '20-30 phút',
      'bestTime': 'Tối (19:00-21:00) khi đèn lên',
      'latitude': 16.4625,
      'longitude': 107.5904,
      'address': 'Nối đường Lê Lợi và Trần Hưng Đạo, Huế',
      'highlights': [
        'Kiến trúc Pháp cổ kính',
        'Đèn chiếu sáng màu sắc',
        'View sông Hương đẹp',
        'Địa điểm check-in hot',
      ],
      'tips': 'Miễn phí, đến vào tối để ngắm đèn và chụp ảnh đẹp.',
      'nearbyHotels': [],
    },
    {
      'name': 'Hồ Thuỷ Tiên',
      'category': 'Làng tẩm',
      'description':
          'Khu du lịch Hồ Thuỷ Tiên từng là công viên nước bị bỏ hoang, giờ trở thành điểm check-in độc đáo với vẻ đẹp hoang sơ, ma mị. Có tượng rồng khổng lồ và các công trình kiến trúc đặc biệt.',
      'imageUrl':
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
        'https://images.unsplash.com/photo-1565008576549-57569a49371d?w=800',
        'https://images.unsplash.com/photo-1604999565976-8913ad2ddb7c?w=800',
      ],
      'rating': 4.3,
      'reviews': 1650,
      'price': 40000,
      'entryFee': 40000,
      'openTime': '7:00 - 17:00',
      'openingHours': '7:00 - 17:00 (cả tuần)',
      'duration': '1-1.5 giờ',
      'bestTime': 'Buổi chiều mát mẻ',
      'latitude': 16.4012,
      'longitude': 107.5234,
      'address': 'Thủy Bằng, Hương Thủy, Huế',
      'highlights': [
        'Tượng rồng khổng lồ',
        'Kiến trúc độc đáo bỏ hoang',
        'Hồ nước xanh mát',
        'Điểm chụp ảnh đẹp',
      ],
      'tips':
          'Cẩn thận khi di chuyển vì công trình xuống cấp, mang theo nước uống.',
      'nearbyHotels': [],
    },
    {
      'name': 'Bãi biển Thuận An',
      'category': 'Làng tẩm',
      'description':
          'Bãi biển Thuận An cách trung tâm Huế khoảng 15km, là nơi lý tưởng để tắm biển, thư giãn. Biển đẹp, cát trắng, nước trong xanh, có nhiều hàng quán hải sản tươi ngon.',
      'imageUrl':
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
      'imageUrls': [
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
        'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=800',
        'https://images.unsplash.com/photo-1505142468610-359e7d316be0?w=800',
      ],
      'rating': 4.5,
      'reviews': 2340,
      'price': 0,
      'entryFee': 0,
      'openTime': '5:00 - 19:00',
      'openingHours': '5:00 - 19:00 (tốt nhất)',
      'duration': '2-4 giờ',
      'bestTime': 'Buổi sáng sớm hoặc chiều mát',
      'latitude': 16.5234,
      'longitude': 107.6789,
      'address': 'Thuận An, Phú Vang, Huế',
      'highlights': [
        'Bãi biển đẹp, cát trắng',
        'Nước biển trong xanh',
        'Hải sản tươi ngon',
        'Hoàng hôn tuyệt đẹp',
      ],
      'tips':
          'Miễn phí, mang đồ tắm biển và kem chống nắng. Có thể thuê xe máy hoặc taxi đến.',
      'nearbyHotels': [],
    },
  ];

  try {
    int added = 0;

    for (var attraction in attractions) {
      // Kiểm tra xem địa điểm đã tồn tại chưa
      final existing = await attractionsRef
          .where('name', isEqualTo: attraction['name'])
          .get();

      if (existing.docs.isEmpty) {
        await attractionsRef.add(attraction);
        print('✅ Đã thêm: ${attraction['name']}');
        added++;
      } else {
        print('⚠️  Đã tồn tại: ${attraction['name']}');
      }
    }

    print('\n🎉 Hoàn thành!');
    print('✅ Đã thêm mới: $added địa điểm');
    print('📍 Tổng cộng: ${attractions.length} địa điểm du lịch Huế');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
