import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('📤 Đang upload ảnh Chợ Đông Ba lên Firebase Storage...\n');

  final storage = FirebaseStorage.instance;
  final firestore = FirebaseFirestore.instance;

  try {
    // Upload ảnh lên Firebase Storage
    final file = File('assets/images/icons/cho-dong-ba-hue-1.jpg');

    if (!await file.exists()) {
      print('❌ Không tìm thấy file: ${file.path}');
      return;
    }

    print('📁 Đang upload file: ${file.path}');

    final storageRef = storage.ref().child('attractions/cho-dong-ba.jpg');
    final uploadTask = await storageRef.putFile(file);
    final downloadUrl = await uploadTask.ref.getDownloadURL();

    print('✅ Upload thành công!');
    print('🔗 URL: $downloadUrl\n');

    // Thêm địa điểm Chợ Đông Ba vào Firestore
    print('💾 Đang thêm Chợ Đông Ba vào Firestore...');

    await firestore.collection('places').add({
      'name': 'Chợ Đông Ba',
      'category': 'Văn hóa',
      'description':
          'Chợ Đông Ba là khu chợ lớn nhất tại Huế, được xây dựng từ năm 1887. Đây là nơi tập trung mua bán các sản phẩm đặc sản Huế, từ mè xửng, bánh khoái đến các loại nón bài thơ truyền thống.',
      'imageUrl': downloadUrl,
      'imageUrls': [downloadUrl],
      'rating': 4.3,
      'reviews': 850,
      'price': 'Miễn phí',
      'entryFee': 0,
      'openTime': '5:00 - 20:00',
      'openingHours': 'Hằng ngày từ 5:00 đến 20:00',
      'duration': '1-2 giờ',
      'bestTime': 'Buổi sáng (6:00-9:00) để trải nghiệm không khí nhộn nhịp',
      'latitude': 16.4637,
      'longitude': 107.5909,
      'address': 'Trần Hưng Đạo, Phú Hội, Thành phố Huế',
      'highlights': [
        'Chợ truyền thống lớn nhất Huế',
        'Đặc sản Huế đa dạng',
        'Nón bài thơ thủ công',
        'Ẩm thực đường phố phong phú'
      ],
      'tips':
          'Nên đi vào buổi sáng sớm để mua hải sản tươi và trải nghiệm không khí chợ sôi động nhất. Mặc cả là một phần văn hóa tại đây.',
      'nearbyHotels': [],
    });

    print('✅ Đã thêm Chợ Đông Ba thành công!\n');
    print('🎉 Hoàn thành!');
  } catch (e) {
    print('❌ Lỗi: $e');
  }
}
