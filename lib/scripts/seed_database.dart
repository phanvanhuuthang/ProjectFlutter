import 'package:firebase_core/firebase_core.dart';
import 'package:hue_travel_app/firebase_options.dart';
import 'package:hue_travel_app/services/seed_data.dart';

/// Script để seed dữ liệu vào Firestore Database
///
/// Cách chạy:
/// 1. Từ terminal, chạy: flutter run -d chrome lib/scripts/seed_database.dart
/// 2. Hoặc thêm vào main.dart và gọi từ một button trong app
///
/// Lưu ý: Script này sẽ thêm dữ liệu mới vào database.
/// Nếu muốn xóa dữ liệu cũ trước, uncomment dòng clearAllData()

void main() async {
  print('========================================');
  print('BẮT ĐẦU SEED DATABASE');
  print('========================================');

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('✓ Đã kết nối Firebase');

  final seedData = SeedData();

  try {
    // Uncomment dòng dưới nếu muốn xóa toàn bộ dữ liệu cũ trước
    // print('\n⚠️  Đang xóa dữ liệu cũ...');
    // await seedData.clearAllData();
    // print('✓ Đã xóa dữ liệu cũ\n');

    // Seed tất cả dữ liệu
    await seedData.seedAllData();

    print('\n========================================');
    print('✅ HOÀN THÀNH SEED DATABASE!');
    print('========================================');
    print('Tổng kết:');
    print('- 15 địa điểm (Places)');
    print('- 8 tour du lịch (Tours)');
    print('- 10 nhà hàng (Restaurants)');
    print('- 10 khách sạn (Hotels)');
    print('========================================');
  } catch (e) {
    print('\n========================================');
    print('❌ LỖI KHI SEED DATABASE');
    print('========================================');
    print('Chi tiết lỗi: $e');
    print('========================================');
  }
}
