import 'package:cloud_firestore/cloud_firestore.dart';
import 'vehicle_model.dart';

class Rental {
  final String id;
  final String userId;
  final Vehicle vehicle;
  final int rentalDays;
  final String startDate;
  final String customerName;
  final String customerPhone;
  final double totalPrice;
  final double deposit;
  final String status; // 'confirmed', 'cancelled', 'completed'
  final DateTime rentalDate;

  Rental({
    required this.id,
    required this.userId,
    required this.vehicle,
    required this.rentalDays,
    required this.startDate,
    required this.customerName,
    required this.customerPhone,
    required this.totalPrice,
    required this.deposit,
    required this.status,
    required this.rentalDate,
  });

  factory Rental.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    // Create a mock document for Vehicle
    final vehicleData = data['vehicle'] as Map<String, dynamic>;
    final mockVehicleDoc = _MockDocumentSnapshot(vehicleData);

    return Rental(
      id: doc.id,
      userId: data['userId'] ?? '',
      vehicle: Vehicle.fromFirestore(mockVehicleDoc),
      rentalDays: data['rentalDays'] ?? 0,
      startDate: data['startDate'] ?? '',
      customerName: data['customerName'] ?? '',
      customerPhone: data['customerPhone'] ?? '',
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      deposit: (data['deposit'] ?? 0).toDouble(),
      status: data['status'] ?? 'confirmed',
      rentalDate: (data['rentalDate'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'vehicle': vehicle.toMap(),
      'rentalDays': rentalDays,
      'startDate': startDate,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'totalPrice': totalPrice,
      'deposit': deposit,
      'status': status,
      'rentalDate': Timestamp.fromDate(rentalDate),
    };
  }
}

// Mock DocumentSnapshot for nested data
// ignore: subtype_of_sealed_class
class _MockDocumentSnapshot implements DocumentSnapshot {
  final Map<String, dynamic> _data;

  _MockDocumentSnapshot(this._data);

  @override
  String get id => _data['id'] ?? '';

  @override
  Map<String, dynamic> data() => _data;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
