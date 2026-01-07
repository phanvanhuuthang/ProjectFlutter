import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🍜 Đang thêm dữ liệu ẩm thực mẫu với địa chỉ...\n');

  final firestore = FirebaseFirestore.instance;
  final foodsRef = firestore.collection('foods');

  final foods = [
    {
      'name': 'Bún bò Huế',
      'category': 'Món chính',
      'type': 'food',
      'description':
          'Món bún truyền thống với nước dùng đậm đà từ xương heo, bò, sả và mắm ruốc',
      'imageUrl':
          'https://images.unsplash.com/photo-1582878826629-29b7ad1cdc43?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1582878826629-29b7ad1cdc43?w=800&q=80'
      ],
      'rating': 4.5,
      'reviews': 1200,
      'priceRange': '30,000đ - 50,000đ',
      'avgPrice': 40000,
      'spicyLevel': 3,
      'taste': ['Cay', 'Đậm đà', 'Thơm'],
      'ingredients': ['Bún', 'Thịt bò', 'Chả', 'Sả', 'Mắm ruốc'],
      'bestPlaces': [
        {
          'name': 'Bún Bò Đông Ba',
          'address': 'Đường Trần Hưng Đạo, phường Phú Hội, thành phố Huế',
          'rating': 4.5,
          'phone': '0234 3838 888',
        }
      ],
      'tips': 'Nên ăn khi còn nóng, thêm rau sống và chanh để tăng hương vị',
      'bestTime': 'Buổi sáng hoặc trưa',
    },
    {
      'name': 'Cơm hến',
      'category': 'Món chính',
      'type': 'food',
      'description': 'Món ăn dân dã với hến xào thơm ngon, ăn kèm cơm nguội',
      'imageUrl':
          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800&q=80'
      ],
      'rating': 4.3,
      'reviews': 800,
      'priceRange': '15,000đ - 25,000đ',
      'avgPrice': 20000,
      'spicyLevel': 1,
      'taste': ['Ngọt', 'Đậm đà'],
      'ingredients': ['Cơm nguội', 'Hến', 'Rau sống', 'Đậu phộng'],
      'bestPlaces': [
        {
          'name': 'Cơm Hến Bà Ba',
          'address': 'Đường Nguyễn Bỉnh Khiêm, phường Vĩnh Ninh, thành phố Huế',
          'rating': 4.3,
          'phone': '0234 3845 123',
        }
      ],
      'tips': 'Trộn đều tất cả nguyên liệu trước khi ăn',
      'bestTime': 'Bất kỳ lúc nào',
    },
    {
      'name': 'Bánh khoái',
      'category': 'Món ăn vặt',
      'type': 'food',
      'description':
          'Bánh xèo nhỏ giòn tan, ăn kèm với rau sống và nước mắm chua ngọt',
      'imageUrl':
          'https://images.unsplash.com/photo-1626804475297-41608ea09aeb?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1626804475297-41608ea09aeb?w=800&q=80'
      ],
      'rating': 4.6,
      'reviews': 950,
      'priceRange': '5,000đ - 10,000đ/cái',
      'avgPrice': 7000,
      'spicyLevel': 0,
      'taste': ['Giòn', 'Thơm'],
      'ingredients': ['Bột gạo', 'Tôm', 'Thịt', 'Rau sống'],
      'bestPlaces': [
        {
          'name': 'Bánh Khoái Lạc Thiện',
          'address': 'Đường Đinh Tiên Hoàng, phường Thuận Thành, thành phố Huế',
          'rating': 4.6,
          'phone': '0234 3826 456',
        }
      ],
      'tips': 'Ăn ngay khi còn nóng để giòn nhất',
      'bestTime': 'Chiều và tối',
    },
    {
      'name': 'Bánh bèo',
      'category': 'Món ăn vặt',
      'type': 'food',
      'description': 'Bánh nhỏ xinh làm từ bột gạo, mềm mịn với nhân tôm chấy',
      'imageUrl':
          'https://images.unsplash.com/photo-1626804475297-41608ea09aeb?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1626804475297-41608ea09aeb?w=800&q=80'
      ],
      'rating': 4.5,
      'reviews': 720,
      'priceRange': '20,000đ - 30,000đ/dĩa',
      'avgPrice': 25000,
      'spicyLevel': 0,
      'taste': ['Mềm', 'Ngọt', 'Béo'],
      'ingredients': ['Bột gạo', 'Tôm chấy', 'Nước mắm', 'Hành phi'],
      'bestPlaces': [
        {
          'name': 'Nhà Hàng Bếp Nước',
          'address': 'Đường Lý Thường Kiệt, phường Phú Hội, thành phố Huế',
          'rating': 4.5,
          'phone': '0234 3822 789',
        }
      ],
      'tips': 'Ăn kèm với nước mắm chua ngọt',
      'bestTime': 'Chiều và tối',
    },
    {
      'name': 'Nem lụi',
      'category': 'Món ăn vặt',
      'type': 'food',
      'description': 'Nem nướng trên que tre, thơm lừng mùi sả nướng',
      'imageUrl':
          'https://images.unsplash.com/photo-1603073362394-aa03e3dfd1df?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1603073362394-aa03e3dfd1df?w=800&q=80'
      ],
      'rating': 4.4,
      'reviews': 890,
      'priceRange': '5,000đ - 8,000đ/que',
      'avgPrice': 6000,
      'spicyLevel': 1,
      'taste': ['Thơm', 'Ngọt'],
      'ingredients': ['Thịt heo', 'Sả', 'Mỡ heo', 'Gia vị'],
      'bestPlaces': [
        {
          'name': 'Quán Nem Lụi Hương Giang',
          'address': 'Đường Bùi Thị Xuân, phường Phú Hội, thành phố Huế',
          'rating': 4.4,
          'phone': '0234 3831 234',
        }
      ],
      'tips': 'Cuốn với bánh tráng, rau sống và chấm mắm nêm',
      'bestTime': 'Chiều và tối',
    },
    {
      'name': 'Chè Huế',
      'category': 'Tráng miệng',
      'type': 'drink',
      'description':
          'Chè truyền thống với nhiều lớp nguyên liệu đa dạng màu sắc',
      'imageUrl':
          'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=800&q=80',
      'imageUrls': [
        'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=800&q=80'
      ],
      'rating': 4.6,
      'reviews': 650,
      'priceRange': '15,000đ - 25,000đ',
      'avgPrice': 20000,
      'spicyLevel': 0,
      'taste': ['Ngọt', 'Mát lạnh'],
      'ingredients': ['Đậu đỏ', 'Đậu xanh', 'Thạch', 'Nước cốt dừa', 'Đá bào'],
      'bestPlaces': [
        {
          'name': 'Quán Chè Hẻm',
          'address': 'Đường Nguyễn Công Trứ, phường Phú Hội, thành phố Huế',
          'rating': 4.6,
          'phone': '0234 3829 567',
        }
      ],
      'tips': 'Ăn khi trời nóng để giải nhiệt',
      'bestTime': 'Chiều và tối',
    },
  ];

  try {
    for (var food in foods) {
      await foodsRef.add(food);
      print('✅ Đã thêm: ${food['name']}');
    }
    print('\n🎉 Hoàn thành! Đã thêm ${foods.length} món ăn');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
