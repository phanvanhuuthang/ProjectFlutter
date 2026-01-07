import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;

  try {
    print('🔍 Đang kiểm tra tất cả khách sạn trong database...\n');

    // Lấy tất cả khách sạn
    final snapshot = await firestore.collection('hotels').get();
    print('📊 Tổng số khách sạn: ${snapshot.docs.length}\n');

    int updatedCount = 0;
    int alreadyOkCount = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final name = data['name'] ?? 'Unknown';
      final price = (data['price'] ?? 0).toDouble();
      final pricePerNight = (data['pricePerNight'] ?? 0).toDouble();
      final rooms = data['rooms'] as List? ?? [];

      print('🏨 ${doc.id}: $name');
      print('   Giá hiện tại: $price / $pricePerNight');

      // Kiểm tra nếu giá = 0 hoặc rooms chưa có giá
      bool needsUpdate = false;
      Map<String, dynamic> updates = {};

      if (price == 0 || pricePerNight == 0) {
        needsUpdate = true;
        print('   ⚠️ Giá = 0, cần cập nhật!');
      }

      // Kiểm tra rooms
      bool roomsNeedUpdate = false;
      List<Map<String, dynamic>> updatedRooms = [];

      for (var room in rooms) {
        if (room is Map<String, dynamic>) {
          var updatedRoom = Map<String, dynamic>.from(room);

          // Kiểm tra các field cần thiết
          if (!room.containsKey('capacity') || room['capacity'] == null) {
            updatedRoom['capacity'] = 2;
            roomsNeedUpdate = true;
          }

          if (!room.containsKey('size') || room['size'] is String) {
            // Convert "28 m²" to 28
            if (room['size'] is String) {
              final sizeStr = room['size'] as String;
              final sizeNum =
                  int.tryParse(sizeStr.replaceAll(RegExp(r'[^0-9]'), '')) ?? 25;
              updatedRoom['size'] = sizeNum;
              roomsNeedUpdate = true;
            } else if (room['size'] == null) {
              updatedRoom['size'] = 25;
              roomsNeedUpdate = true;
            }
          }

          if (!room.containsKey('bedType')) {
            updatedRoom['bedType'] = 'Giường đôi';
            roomsNeedUpdate = true;
          }

          if (!room.containsKey('availableRooms')) {
            updatedRoom['availableRooms'] = 5;
            roomsNeedUpdate = true;
          }

          if (!room.containsKey('description')) {
            updatedRoom['description'] =
                'Phòng ${room['name']} với đầy đủ tiện nghi hiện đại.';
            roomsNeedUpdate = true;
          }

          if (!room.containsKey('gallery')) {
            updatedRoom['gallery'] = [room['imageUrl'] ?? ''];
            roomsNeedUpdate = true;
          }

          // Đảm bảo price là số
          if (room['price'] == null || room['price'] == 0) {
            // Gán giá mặc định dựa trên tên phòng
            final roomName = (room['name'] ?? '').toLowerCase();
            if (roomName.contains('suite') || roomName.contains('villa')) {
              updatedRoom['price'] = 2500000.0;
            } else if (roomName.contains('superior') ||
                roomName.contains('deluxe')) {
              updatedRoom['price'] = 1200000.0;
            } else {
              updatedRoom['price'] = 850000.0;
            }
            roomsNeedUpdate = true;
          }

          updatedRooms.add(updatedRoom);
        }
      }

      if (roomsNeedUpdate) {
        updates['rooms'] = updatedRooms;
        needsUpdate = true;
        print('   🔧 Cập nhật cấu trúc rooms');
      }

      // Cập nhật giá chính của khách sạn
      if (price == 0 || pricePerNight == 0) {
        double newPrice = 850000.0;

        // Tính giá từ phòng rẻ nhất
        if (updatedRooms.isNotEmpty) {
          final prices = updatedRooms
              .map((r) => (r['price'] ?? 850000.0) as double)
              .toList();
          prices.sort();
          newPrice = prices.first;
        }

        updates['price'] = newPrice;
        updates['pricePerNight'] = newPrice;
      }

      if (needsUpdate) {
        await firestore.collection('hotels').doc(doc.id).update(updates);
        updatedCount++;
        print('   ✅ Đã cập nhật!\n');
      } else {
        alreadyOkCount++;
        print('   ✓ OK\n');
      }
    }

    print('═══════════════════════════════════════');
    print('🎉 Hoàn thành!');
    print('✅ Đã cập nhật: $updatedCount khách sạn');
    print('✓ Đã OK sẵn: $alreadyOkCount khách sạn');
    print('📊 Tổng: ${snapshot.docs.length} khách sạn');
    print('═══════════════════════════════════════');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
