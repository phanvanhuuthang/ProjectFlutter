import 'package:cloud_firestore/cloud_firestore.dart';

class SeedData {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Seed places data
  Future<void> seedPlaces() async {
    final places = [
      {
        'name': 'Đại Nội Huế',
        'description':
            'Quần thể di tích Cố đô Huế là mộtần quần thể kiến trúc hoàng cung nằm tại thành phố Huế, Việt Nam. Đại Nội Huế được xây dựng vào đầu thế kỷ 19 dưới thời vua Gia Long và là trung tâm chính trị của triều Nguyễn.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fdai_noi_hue.jpg?alt=media',
        'latitude': 16.4637,
        'longitude': 107.5909,
        'category': 'historical',
        'rating': 4.8,
        'entrance_fee': 200000.0,
        'opening_hours': '6:30 - 17:30',
        'address': 'Đường 23 Tháng 8, Phú Hậu, Thành phố Huế',
        'phone': '0234 3523 237',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Chùa Thiên Mụ',
        'description':
            'Chùa Thiên Mụ hay còn gọi là chùa Linh Mụ, là một ngôi chùa cổ nằm trên đồi Hà Khê, bờ bắc dòng Sông Hương, cách trung tâm thành phố Huế khoảng 5 km về phía tây. Chùa được xây dựng vào năm 1601.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fchua_thien_mu.jpg?alt=media',
        'latitude': 16.4494,
        'longitude': 107.5488,
        'category': 'religious',
        'rating': 4.7,
        'entrance_fee': 0.0,
        'opening_hours': '6:00 - 18:00',
        'address': 'Kim Long, Thành phố Huế',
        'phone': '0234 3846 566',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Lăng Khải Định',
        'description':
            'Lăng Khải Định là lăng mộ của vua Khải Định, vị vua thứ 12 của triều Nguyễn. Lăng được khởi công xây dựng từ năm 1920 và hoàn thành vào năm 1931. Đây là công trình kiến trúc độc đáo kết hợp phong cách Đông Tây.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Flang_khai_dinh.jpg?alt=media',
        'latitude': 16.4375,
        'longitude': 107.6034,
        'category': 'historical',
        'rating': 4.6,
        'entrance_fee': 150000.0,
        'opening_hours': '7:00 - 17:30',
        'address': 'Thủy Bằng, Hương Thủy, Thừa Thiên Huế',
        'phone': '0234 3586 682',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Lăng Minh Mạng',
        'description':
            'Lăng Minh Mạng là lăng mộ của vua Minh Mạng, vị vua thứ 2 của triều Nguyễn. Lăng được khởi công xây dựng năm 1840 và hoàn thành vào năm 1843. Công trình được xây dựng theo quan niệm âm dương ngũ hành.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Flang_minh_mang.jpg?alt=media',
        'latitude': 16.4125,
        'longitude': 107.5847,
        'category': 'historical',
        'rating': 4.7,
        'entrance_fee': 150000.0,
        'opening_hours': '7:00 - 17:00',
        'address': 'Hương Thọ, Hương Trà, Thừa Thiên Huế',
        'phone': '0234 3586 682',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Lăng Tự Đức',
        'description':
            'Lăng Tự Đức là lăng mộ của vua Tự Đức, vị vua thứ 4 của triều Nguyễn. Lăng được xây dựng từ năm 1864 đến 1867. Đây là một quần thể kiến trúc hài hòa với thiên nhiên, được coi là một trong những lăng tẩm đẹp nhất.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Flang_tu_duc.jpg?alt=media',
        'latitude': 16.4209,
        'longitude': 107.5848,
        'category': 'historical',
        'rating': 4.8,
        'entrance_fee': 150000.0,
        'opening_hours': '7:00 - 17:30',
        'address': 'Thủy Xuân, Hương Thủy, Thừa Thiên Huế',
        'phone': '0234 3586 682',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Bãi biển Thuận An',
        'description':
            'Bãi biển Thuận An nằm cách trung tâm thành phố Huế khoảng 15km về phía đông bắc. Đây là một trong những bãi biển đẹp nhất của Huế với bờ cát trắng trải dài, nước biển trong xanh và nhiều dịch vụ vui chơi giải trí.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fbai_bien_thuan_an.jpg?alt=media',
        'latitude': 16.5128,
        'longitude': 107.6892,
        'category': 'nature',
        'rating': 4.5,
        'entrance_fee': 0.0,
        'opening_hours': '24/7',
        'address': 'Thuận An, Phú Vang, Thừa Thiên Huế',
        'phone': '',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Bãi biển Lăng Cô',
        'description':
            'Vịnh Lăng Cô được xem là một trong những vịnh biển đẹp nhất thế giới. Với bờ cát trắng mịn, nước biển trong xanh và cảnh quan thiên nhiên hoang sơ, đây là điểm đến lý tưởng cho du khách yêu thích biển.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fbai_bien_lang_co.jpg?alt=media',
        'latitude': 16.2411,
        'longitude': 108.0547,
        'category': 'nature',
        'rating': 4.9,
        'entrance_fee': 0.0,
        'opening_hours': '24/7',
        'address': 'Lăng Cô, Phú Lộc, Thừa Thiên Huế',
        'phone': '',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Sông Hương',
        'description':
            'Sông Hương là dòng sông biểu tượng của xứ Huế, chảy qua trung tâm thành phố. Du khách có thể tham gia tour du thuyền trên sông Hương để ngắm cảnh, thưởng thức ca Huế và tìm hiểu văn hóa địa phương.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fsong_huong.jpg?alt=media',
        'latitude': 16.4574,
        'longitude': 107.5905,
        'category': 'nature',
        'rating': 4.7,
        'entrance_fee': 0.0,
        'opening_hours': '24/7',
        'address': 'Thành phố Huế',
        'phone': '',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Chợ Đông Ba',
        'description':
            'Chợ Đông Ba là khu chợ lớn nhất tại Huế, nơi tập trung nhiều mặt hàng từ thực phẩm tươi sống, đồ thủ công mỹ nghệ đến quần áo và đặc sản địa phương. Đây là điểm đến lý tưởng để trải nghiệm văn hóa địa phương.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fcho_dong_ba.jpg?alt=media',
        'latitude': 16.4698,
        'longitude': 107.5874,
        'category': 'cultural',
        'rating': 4.3,
        'entrance_fee': 0.0,
        'opening_hours': '5:00 - 19:00',
        'address': 'Trần Hưng Đạo, Phú Hội, Thành phố Huế',
        'phone': '0234 3826 272',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Đền Hòn Chén',
        'description':
            'Đền Hòn Chén là một ngôi đền linh thiêng nằm trên núi Ngọc Trản, bên bờ sông Hương. Đền thờ các vị thần linh bảo vệ xứ Huế. Từ đây du khách có thể ngắm toàn cảnh sông Hương và cảnh quan xung quanh.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fden_hon_chen.jpg?alt=media',
        'latitude': 16.4287,
        'longitude': 107.5446,
        'category': 'religious',
        'rating': 4.6,
        'entrance_fee': 0.0,
        'opening_hours': '6:00 - 18:00',
        'address': 'Kim Long, Thành phố Huế',
        'phone': '',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Vườn Quốc Gia Bạch Mã',
        'description':
            'Vườn Quốc gia Bạch Mã là khu bảo tồn thiên nhiên với hệ sinh thái đa dạng, nhiều thác nước đẹp và động thực vật phong phú. Đây là điểm đến lý tưởng cho những ai yêu thích khám phá thiên nhiên và leo núi.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fvuon_quoc_gia_bach_ma.jpg?alt=media',
        'latitude': 16.1967,
        'longitude': 107.8547,
        'category': 'nature',
        'rating': 4.8,
        'entrance_fee': 60000.0,
        'opening_hours': '7:00 - 17:00',
        'address': 'Phú Lộc, Thừa Thiên Huế',
        'phone': '0234 3871 330',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Nhà hát Lệ Thanh Tông',
        'description':
            'Nhà hát Lệ Thanh Tông là công trình kiến trúc kết hợp phong cách cổ điển và hiện đại, là địa điểm tổ chức các chương trình nghệ thuật, biểu diễn văn hóa truyền thống và hiện đại của Huế.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fnha_hat_le_thanh_tong.jpg?alt=media',
        'latitude': 16.4621,
        'longitude': 107.5926,
        'category': 'cultural',
        'rating': 4.4,
        'entrance_fee': 0.0,
        'opening_hours': '8:00 - 22:00',
        'address': 'Nguyễn Huệ, Phú Nhuận, Thành phố Huế',
        'phone': '0234 3848 668',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Cầu Trường Tiền',
        'description':
            'Cầu Trường Tiền là cây cầu biểu tượng của Huế, bắc qua sông Hương kết nối hai bờ Bắc - Nam. Cầu được xây dựng vào năm 1899 theo thiết kế của Gustave Eiffel và là một trong những công trình kiến trúc đẹp nhất của thành phố.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fcau_truong_tien.jpg?alt=media',
        'latitude': 16.4610,
        'longitude': 107.5896,
        'category': 'cultural',
        'rating': 4.6,
        'entrance_fee': 0.0,
        'opening_hours': '24/7',
        'address': 'Lê Lợi, Phú Hội, Thành phố Huế',
        'phone': '',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Làng hương Thủy Xuân',
        'description':
            'Làng hương Thủy Xuân là làng nghề truyền thống làm hương nổi tiếng ở Huế. Du khách có thể tham quan quy trình làm hương thủ công và mua các sản phẩm hương trầm chất lượng.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Flang_huong_thuy_xuan.jpg?alt=media',
        'latitude': 16.4298,
        'longitude': 107.6124,
        'category': 'cultural',
        'rating': 4.5,
        'entrance_fee': 0.0,
        'opening_hours': '7:00 - 18:00',
        'address': 'Thủy Xuân, Hương Thủy, Thừa Thiên Huế',
        'phone': '',
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Đồi Vọng Cảnh',
        'description':
            'Đồi Vọng Cảnh là điểm ngắm hoàng hôn đẹp nhất ở Huế, nơi du khách có thể nhìn thấy toàn cảnh thành phố Huế, sông Hương và Đại Nội từ trên cao. Đặc biệt đẹp vào lúc hoàng hôn.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/places%2Fdoi_vong_canh.jpg?alt=media',
        'latitude': 16.4532,
        'longitude': 107.5678,
        'category': 'nature',
        'rating': 4.7,
        'entrance_fee': 0.0,
        'opening_hours': '24/7',
        'address': 'Kim Long, Thành phố Huế',
        'phone': '',
        'created_at': FieldValue.serverTimestamp(),
      },
    ];

    for (var place in places) {
      await _firestore.collection('places').add(place);
    }
  }

  // Seed tours data
  Future<void> seedTours() async {
    final tours = [
      {
        'name': 'Tour Tham Quan Đại Nội - Chùa Thiên Mụ',
        'description':
            'Khám phá hai điểm đến biểu tượng của Huế: Đại Nội Huế với kiến trúc hoàng cung độc đáo và Chùa Thiên Mụ cổ kính bên bờ sông Hương. Tour bao gồm hướng dẫn viên chuyên nghiệp và xe đưa đón.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_dai_noi.jpg?alt=media',
        'price': 500000.0,
        'duration': '4 giờ',
        'max_people': 20,
        'include': 'Vé tham quan, hướng dẫn viên, xe đưa đón',
        'exclude': 'Ăn uống, chi phí cá nhân',
        'schedule': '8:00 - 12:00 hoặc 13:00 - 17:00',
        'rating': 4.8,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Tour Khám Phá 3 Lăng Tẩm Hoàng Gia',
        'description':
            'Tham quan 3 lăng tẩm đẹp nhất của triều Nguyễn: Lăng Tự Đức, Lăng Khải Định và Lăng Minh Mạng. Tìm hiểu về lịch sử và văn hóa triều Nguyễn qua các công trình kiến trúc độc đáo.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_lang_tam.jpg?alt=media',
        'price': 700000.0,
        'duration': '6 giờ',
        'max_people': 15,
        'include': 'Vé tham quan 3 lăng, hướng dẫn viên, xe đưa đón, nước uống',
        'exclude': 'Bữa trưa, chi phí cá nhân',
        'schedule': '8:00 - 14:00',
        'rating': 4.9,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Tour Du Thuyền Sông Hương - Ca Huế',
        'description':
            'Trải nghiệm du thuyền trên sông Hương thơ mộng, thưởng thức ca Huế truyền thống và ngắm hoàng hôn. Tour bao gồm ăn nhẹ và đồ uống trên thuyền.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_song_huong.jpg?alt=media',
        'price': 350000.0,
        'duration': '2 giờ',
        'max_people': 30,
        'include': 'Du thuyền, ca sĩ biểu diễn ca Huế, ăn nhẹ, nước uống',
        'exclude': 'Đưa đón khách sạn, chi phí cá nhân',
        'schedule': '16:00 - 18:00',
        'rating': 4.7,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Tour Thiên Nhiên Vườn Quốc Gia Bạch Mã',
        'description':
            'Khám phá vườn quốc gia Bạch Mã với hệ sinh thái đa dạng, leo núi, tham quan các thác nước đẹp như Đỗ Quyên, Ngũ Hồ. Phù hợp cho người yêu thích thiên nhiên và hoạt động ngoài trời.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_bach_ma.jpg?alt=media',
        'price': 800000.0,
        'duration': '8 giờ',
        'max_people': 12,
        'include':
            'Vé vào cửa, hướng dẫn viên, xe đưa đón, bữa trưa, nước uống',
        'exclude': 'Chi phí cá nhân',
        'schedule': '7:00 - 15:00',
        'rating': 4.8,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Tour Ẩm Thực Huế - Khám Phá Hương Vị Cố Đô',
        'description':
            'Trải nghiệm ẩm thực Huế đặc sắc với các món ăn truyền thống như bún bò, bánh khoái, nem lụi, cơm hến. Tham quan chợ Đông Ba và các quán ăn nổi tiếng.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_am_thuc.jpg?alt=media',
        'price': 450000.0,
        'duration': '4 giờ',
        'max_people': 15,
        'include': 'Hướng dẫn viên, xe đưa đón, 6-8 món ăn đặc sản Huế',
        'exclude': 'Chi phí cá nhân',
        'schedule': '18:00 - 22:00',
        'rating': 4.9,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Tour Biển Lăng Cô - Đèo Hải Vân',
        'description':
            'Khám phá vịnh biển Lăng Cô tuyệt đẹp và chinh phục đèo Hải Vân hùng vĩ. Tắm biển, nghỉ ngơi tại resort và thưởng thức hải sản tươi sống.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_lang_co.jpg?alt=media',
        'price': 650000.0,
        'duration': '7 giờ',
        'max_people': 20,
        'include': 'Xe đưa đón, hướng dẫn viên, bữa trưa hải sản, nước uống',
        'exclude': 'Chi phí tắm biển tại resort, chi phí cá nhân',
        'schedule': '8:00 - 15:00',
        'rating': 4.8,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Tour Đạp Xe Làng Cổ - Trải Nghiệm Văn Hóa',
        'description':
            'Đạp xe khám phá các làng nghề truyền thống như làng hương Thủy Xuân, làng nón bài thơ Phú Cẩm. Trải nghiệm làm nghề thủ công và tìm hiểu đời sống người dân địa phương.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_dap_xe.jpg?alt=media',
        'price': 400000.0,
        'duration': '5 giờ',
        'max_people': 10,
        'include': 'Xe đạp, hướng dẫn viên, nón lá, nước uống, bữa trưa nhẹ',
        'exclude': 'Chi phí cá nhân',
        'schedule': '8:00 - 13:00',
        'rating': 4.7,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Tour Photography Huế - Săn Ảnh Đẹp',
        'description':
            'Tour dành riêng cho người yêu nhiếp ảnh, đưa bạn đến các địa điểm đẹp nhất của Huế vào những thời điểm ánh sáng lý tưởng. Hướng dẫn bởi nhiếp ảnh gia chuyên nghiệp.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/tours%2Ftour_photography.jpg?alt=media',
        'price': 900000.0,
        'duration': '6 giờ',
        'max_people': 6,
        'include':
            'Nhiếp ảnh gia hướng dẫn, xe đưa đón, vé tham quan, nước uống',
        'exclude': 'Thiết bị nhiếp ảnh, bữa ăn, chi phí cá nhân',
        'schedule': '5:00 - 11:00 hoặc 14:00 - 20:00',
        'rating': 4.9,
        'created_at': FieldValue.serverTimestamp(),
      },
    ];

    for (var tour in tours) {
      await _firestore.collection('tours').add(tour);
    }
  }

  // Seed restaurants data
  Future<void> seedRestaurants() async {
    final restaurants = [
      {
        'name': 'Nhà Hàng Cung Đình Huế',
        'description':
            'Nhà hàng chuyên phục vụ các món ăn cung đình Huế đặc sắc trong không gian sang trọng, lịch sự. Thực đơn phong phú với các món ăn được chế biến theo công thức hoàng cung xưa.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fcung_dinh_hue.jpg?alt=media',
        'address': '3 Nguyễn Sinh Cung, Phú Hội, Thành phố Huế',
        'phone': '0234 3896 668',
        'rating': 4.7,
        'price_range': '200.000đ - 500.000đ',
        'cuisine_type': 'Cung đình Huế',
        'opening_hours': '10:00 - 22:00',
        'latitude': 16.4652,
        'longitude': 107.5891,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Quán Bún Bò Huế Bà Tuyết',
        'description':
            'Quán bún bò nổi tiếng lâu đời ở Huế, được nhiều thực khách trong và ngoài nước yêu thích. Bún bò tại đây có nước dùng đậm đà, thịt bò mềm và rau sống tươi ngon.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fbun_bo_ba_tuyet.jpg?alt=media',
        'address': '41 Nguyễn Công Trứ, Phú Hội, Thành phố Huế',
        'phone': '0234 3821 464',
        'rating': 4.8,
        'price_range': '30.000đ - 50.000đ',
        'cuisine_type': 'Bún bò Huế',
        'opening_hours': '6:00 - 21:00',
        'latitude': 16.4683,
        'longitude': 107.5868,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Nhà Hàng Les Jardins de La Carambole',
        'description':
            'Nhà hàng kết hợp ẩm thực Pháp và Việt trong không gian vườn xanh mát, sang trọng. Đây là lựa chọn lý tưởng cho những bữa ăn lãng mạn hoặc gặp gỡ bạn bè.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fles_jardins.jpg?alt=media',
        'address': '32 Đặng Trần Côn, Vỹ Dạ, Thành phố Huế',
        'phone': '0234 3548 815',
        'rating': 4.6,
        'price_range': '150.000đ - 400.000đ',
        'cuisine_type': 'Âu - Á',
        'opening_hours': '11:00 - 22:30',
        'latitude': 16.4589,
        'longitude': 107.5823,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Quán Cơm Hến Bà Bé',
        'description':
            'Món cơm hến đặc sản Huế với hến nhỏ tươi ngon, trộn cùng cơm, rau sống và các gia vị đặc trưng. Quán nổi tiếng với hương vị truyền thống được giữ gìn qua nhiều thế hệ.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fcom_hen_ba_be.jpg?alt=media',
        'address': '17 Lý Thường Kiệt, Phú Hội, Thành phố Huế',
        'phone': '0234 3827 789',
        'rating': 4.7,
        'price_range': '15.000đ - 30.000đ',
        'cuisine_type': 'Món ăn đường phố Huế',
        'opening_hours': '6:00 - 18:00',
        'latitude': 16.4671,
        'longitude': 107.5857,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Nhà Hàng Ốc Hương',
        'description':
            'Chuyên các món ốc chế biến đa dạng và hải sản tươi sống. Không gian thoáng mát, giá cả phải chăng, là điểm đến yêu thích của người dân địa phương và khách du lịch.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Foc_huong.jpg?alt=media',
        'address': '03 Hải Triều, Vĩnh Ninh, Thành phố Huế',
        'phone': '0234 3836 688',
        'rating': 4.5,
        'price_range': '100.000đ - 300.000đ',
        'cuisine_type': 'Hải sản',
        'opening_hours': '15:00 - 23:00',
        'latitude': 16.4735,
        'longitude': 107.5796,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Quán Bánh Khoái - Nem Lụi Hạnh',
        'description':
            'Chuyên các món bánh khoái giòn rụm và nem lụi thơm ngon, ăn kèm với rau sống và nước chấm đặc biệt. Quán được nhiều du khách đánh giá cao về chất lượng và phục vụ.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fbanh_khoai_hanh.jpg?alt=media',
        'address': '11 Phạm Hồng Thái, Vĩnh Ninh, Thành phố Huế',
        'phone': '0234 3524 674',
        'rating': 4.6,
        'price_range': '30.000đ - 80.000đ',
        'cuisine_type': 'Món ăn Huế',
        'opening_hours': '9:00 - 21:00',
        'latitude': 16.4726,
        'longitude': 107.5812,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Nhà Hàng Bèo Nước',
        'description':
            'Nhà hàng với không gian ven sông, chuyên các món ăn Huế truyền thống. Thực đơn đa dạng từ bún bò, bánh bèo, bánh nậm đến các món ăn vặt đặc sản.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fbeo_nuoc.jpg?alt=media',
        'address': 'Bến Ngự, Kim Long, Thành phố Huế',
        'phone': '0234 3597 368',
        'rating': 4.5,
        'price_range': '50.000đ - 150.000đ',
        'cuisine_type': 'Món ăn Huế',
        'opening_hours': '8:00 - 22:00',
        'latitude': 16.4512,
        'longitude': 107.5734,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Madam Thu Restaurant',
        'description':
            'Nhà hàng gia đình ấm cúng, phục vụ các món ăn Huế và món ăn chay. Được nhiều du khách quốc tế đánh giá cao về chất lượng món ăn và sự thân thiện của chủ quán.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fmadam_thu.jpg?alt=media',
        'address': '7 Đinh Tiên Hoàng, Phú Hội, Thành phố Huế',
        'phone': '0234 3527 243',
        'rating': 4.8,
        'price_range': '80.000đ - 200.000đ',
        'cuisine_type': 'Món ăn Huế, Món chay',
        'opening_hours': '11:00 - 21:00',
        'latitude': 16.4665,
        'longitude': 107.5879,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Quán Chè Hẻm',
        'description':
            'Quán chè truyền thống với hơn 30 loại chè khác nhau, từ chè đậu đỏ, chè bưởi, chè khoai dẻo đến chè thạch rau câu. Không gian nhỏ xinh, giá cả phải chăng.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fche_hem.jpg?alt=media',
        'address': 'Hẻm 35 Nguyễn Thị Minh Khai, Phú Hội, Thành phố Huế',
        'phone': '0905 123 456',
        'rating': 4.6,
        'price_range': '15.000đ - 35.000đ',
        'cuisine_type': 'Chè - Tráng miệng',
        'opening_hours': '13:00 - 22:00',
        'latitude': 16.4688,
        'longitude': 107.5895,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Nhà Hàng Yên',
        'description':
            'Nhà hàng buffet cao cấp với thực đơn phong phú gồm các món Á - Âu, hải sản tươi sống. Không gian sang trọng, phù hợp cho các buổi tiệc và sự kiện.',
        'imageUrl':
            'https://firebasestorage.googleapis.com/v0/b/hue-travel-app-5c79a.appspot.com/o/restaurants%2Fnha_hang_yen.jpg?alt=media',
        'address': 'La Residence Hotel, 5 Lê Lợi, Vĩnh Ninh, Thành phố Huế',
        'phone': '0234 3837 475',
        'rating': 4.7,
        'price_range': '500.000đ - 1.000.000đ',
        'cuisine_type': 'Buffet Á - Âu',
        'opening_hours': '6:00 - 22:00',
        'latitude': 16.4643,
        'longitude': 107.5885,
        'created_at': FieldValue.serverTimestamp(),
      },
    ];

    for (var restaurant in restaurants) {
      await _firestore.collection('restaurants').add(restaurant);
    }
  }

  // Seed hotels data
  Future<void> seedHotels() async {
    final hotels = [
      {
        'name': 'Pilgrimage Village Boutique Resort & Spa',
        'description':
            'Resort 5 sao sang trọng với kiến trúc truyền thống Việt Nam, nằm trong khuôn viên rộng với cây xanh và ao sen. Phòng nghỉ tiện nghi, spa đẳng cấp và dịch vụ chuyên nghiệp.',
        'imageUrl':
            'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
        'address': '130 Minh Mạng, Thủy Xuân, Hương Thủy, Thừa Thiên Huế',
        'phone': '0234 3885 461',
        'rating': 4.8,
        'price_range': '3.000.000đ - 8.000.000đ',
        'star_rating': 5,
        'amenities': [
          'Spa',
          'Hồ bơi',
          'Nhà hàng',
          'Gym',
          'Free WiFi',
          'Đưa đón sân bay'
        ],
        'latitude': 16.4356,
        'longitude': 107.5998,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'La Residence Hue Hotel & Spa',
        'description':
            'Khách sạn 5 sao phong cách Art Deco, nằm bên bờ sông Hương thơ mộng. Phòng nghỉ sang trọng với view sông đẹp, nhà hàng cao cấp và các dịch vụ spa thư giãn.',
        'imageUrl':
            'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
        'address': '5 Lê Lợi, Vĩnh Ninh, Thành phố Huế',
        'phone': '0234 3837 475',
        'rating': 4.9,
        'price_range': '4.000.000đ - 10.000.000đ',
        'star_rating': 5,
        'amenities': [
          'Spa',
          'Hồ bơi',
          'Nhà hàng cao cấp',
          'Bar',
          'Free WiFi',
          'Butler service'
        ],
        'latitude': 16.4643,
        'longitude': 107.5885,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Indochine Palace Hotel',
        'description':
            'Khách sạn 5 sao với kiến trúc Pháp cổ điển, nằm ở vị trí trung tâm. Phòng nghỉ rộng rãi, trang thiết bị hiện đại, phục vụ chuyên nghiệp.',
        'imageUrl':
            'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800',
        'address': '105A Hùng Vương, Phú Nhuận, Thành phố Huế',
        'phone': '0234 3936 666',
        'rating': 4.7,
        'price_range': '2.500.000đ - 6.000.000đ',
        'star_rating': 5,
        'amenities': [
          'Spa',
          'Hồ bơi',
          'Nhà hàng',
          'Gym',
          'Free WiFi',
          'Phòng họp'
        ],
        'latitude': 16.4623,
        'longitude': 107.5912,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Imperial Hue Hotel',
        'description':
            'Khách sạn 4 sao tiện nghi, nằm gần các điểm tham quan chính. Phòng nghỉ sạch sẽ, nhân viên thân thiện, giá cả hợp lý.',
        'imageUrl':
            'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800',
        'address': '8 Hùng Vương, Phú Hội, Thành phố Huế',
        'phone': '0234 3882 222',
        'rating': 4.5,
        'price_range': '800.000đ - 2.000.000đ',
        'star_rating': 4,
        'amenities': ['Hồ bơi', 'Nhà hàng', 'Gym', 'Free WiFi', 'Massage'],
        'latitude': 16.4658,
        'longitude': 107.5897,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Moonlight Hotel Hue',
        'description':
            'Khách sạn 4 sao hiện đại với view sông Hương đẹp. Phòng nghỉ trang bị đầy đủ tiện nghi, nhà hàng rooftop với món ăn ngon và cảnh quan thành phố.',
        'imageUrl':
            'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        'address': '20 Phạm Ngũ Lão, Phú Hội, Thành phố Huế',
        'phone': '0234 3939 999',
        'rating': 4.6,
        'price_range': '1.000.000đ - 2.500.000đ',
        'star_rating': 4,
        'amenities': [
          'Rooftop restaurant',
          'Hồ bơi',
          'Free WiFi',
          'Đưa đón sân bay'
        ],
        'latitude': 16.4672,
        'longitude': 107.5883,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Romance Hotel Hue',
        'description':
            'Khách sạn 3 sao boutique với thiết kế ấm cúng, phong cách Indochine. Vị trí thuận tiện gần phố cổ, nhân viên nhiệt tình, giá cả phải chăng.',
        'imageUrl':
            'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800',
        'address': '16 Nguyễn Thái Học, Phú Hội, Thành phố Huế',
        'phone': '0234 3938 888',
        'rating': 4.4,
        'price_range': '500.000đ - 1.200.000đ',
        'star_rating': 3,
        'amenities': ['Nhà hàng', 'Free WiFi', 'Cho thuê xe', 'Tour booking'],
        'latitude': 16.4669,
        'longitude': 107.5876,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Jade Hotel Hue',
        'description':
            'Khách sạn 3 sao với phòng nghỉ sạch sẽ, thoáng mát. Nhân viên thân thiện, sẵn sàng hỗ trợ du khách về thông tin du lịch và đặt tour.',
        'imageUrl':
            'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?w=800',
        'address': '46 Trần Cao Vân, Phú Hội, Thành phố Huế',
        'phone': '0234 3826 666',
        'rating': 4.3,
        'price_range': '400.000đ - 900.000đ',
        'star_rating': 3,
        'amenities': ['Free WiFi', 'Bữa sáng', 'Cho thuê xe máy', 'Giặt ủi'],
        'latitude': 16.4681,
        'longitude': 107.5869,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Cherry Hotel Hue',
        'description':
            'Khách sạn mini 2 sao giá rẻ, phù hợp cho du khách có ngân sách hạn chế. Phòng nghỉ nhỏ gọn nhưng đầy đủ tiện nghi cơ bản.',
        'imageUrl':
            'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800',
        'address': '30 Chu Văn An, Phú Hội, Thành phố Huế',
        'phone': '0234 3824 888',
        'rating': 4.1,
        'price_range': '200.000đ - 500.000đ',
        'star_rating': 2,
        'amenities': ['Free WiFi', 'Điều hòa', 'Bữa sáng đơn giản'],
        'latitude': 16.4692,
        'longitude': 107.5862,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Hue Serene Palace Hotel',
        'description':
            'Khách sạn 4 sao với thiết kế hiện đại, phòng nghỉ rộng rãi. Hồ bơi trên sân thượng với view toàn cảnh thành phố Huế.',
        'imageUrl':
            'https://images.unsplash.com/photo-1549294413-26f195200c16?w=800',
        'address': '15 Lý Thường Kiệt, Phú Hội, Thành phố Huế',
        'phone': '0234 3929 999',
        'rating': 4.6,
        'price_range': '1.200.000đ - 3.000.000đ',
        'star_rating': 4,
        'amenities': ['Rooftop pool', 'Spa', 'Nhà hàng', 'Gym', 'Free WiFi'],
        'latitude': 16.4676,
        'longitude': 107.5871,
        'created_at': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Azura Hotel Hue',
        'description':
            'Khách sạn boutique 3 sao với thiết kế tinh tế, phong cách hiện đại. Vị trí trung tâm, gần chợ Đông Ba và các nhà hàng nổi tiếng.',
        'imageUrl':
            'https://images.unsplash.com/photo-1512918728675-ed5a9ecdebfd?w=800',
        'address': '50 Hùng Vương, Vĩnh Ninh, Thành phố Huế',
        'phone': '0234 3925 777',
        'rating': 4.5,
        'price_range': '600.000đ - 1.500.000đ',
        'star_rating': 3,
        'amenities': [
          'Free WiFi',
          'Bữa sáng buffet',
          'Đưa đón sân bay',
          'Tour booking'
        ],
        'latitude': 16.4698,
        'longitude': 107.5889,
        'created_at': FieldValue.serverTimestamp(),
      },
    ];

    for (var hotel in hotels) {
      await _firestore.collection('hotels').add(hotel);
    }
  }

  // Seed all data
  Future<void> seedAllData() async {
    try {
      print('Bắt đầu seed dữ liệu...');

      print('Đang seed Places...');
      await seedPlaces();
      print('✓ Đã seed Places thành công!');

      print('Đang seed Tours...');
      await seedTours();
      print('✓ Đã seed Tours thành công!');

      print('Đang seed Restaurants...');
      await seedRestaurants();
      print('✓ Đã seed Restaurants thành công!');

      print('Đang seed Hotels...');
      await seedHotels();
      print('✓ Đã seed Hotels thành công!');

      print('========================================');
      print('Hoàn thành seed tất cả dữ liệu!');
      print('========================================');
    } catch (e) {
      print('Lỗi khi seed dữ liệu: $e');
      rethrow;
    }
  }

  // Clear all data (optional - for testing)
  Future<void> clearAllData() async {
    try {
      final collections = ['places', 'tours', 'restaurants', 'hotels'];

      for (var collection in collections) {
        final snapshot = await _firestore.collection(collection).get();
        for (var doc in snapshot.docs) {
          await doc.reference.delete();
        }
        print('Đã xóa collection: $collection');
      }

      print('Đã xóa tất cả dữ liệu!');
    } catch (e) {
      print('Lỗi khi xóa dữ liệu: $e');
      rethrow;
    }
  }
}
