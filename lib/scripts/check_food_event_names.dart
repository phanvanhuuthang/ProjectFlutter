import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('📋 Đang kiểm tra tên món ăn và sự kiện trong database...\n');

  final firestore = FirebaseFirestore.instance;

  // Kiểm tra foods
  print('🍜 Món ăn:');
  final foodsSnapshot = await firestore.collection('foods').get();
  for (var doc in foodsSnapshot.docs) {
    final data = doc.data();
    print('  - ${data['name']}');
  }

  // Kiểm tra events
  print('\n🎉 Sự kiện:');
  final eventsSnapshot = await firestore.collection('events').get();
  for (var doc in eventsSnapshot.docs) {
    final data = doc.data();
    print('  - ${data['name']}');
  }
}
