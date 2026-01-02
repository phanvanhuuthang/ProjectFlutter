import 'package:cloud_firestore/cloud_firestore.dart';
import 'hotel_model.dart';

class Booking {
  final String id;
  final String userId;
  final Hotel hotel;
  final Room room;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final double totalPrice;
  final String status; // confirmed, cancelled, completed
  final DateTime bookingDate;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String? specialRequest;

  Booking({
    required this.id,
    required this.userId,
    required this.hotel,
    required this.room,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    required this.totalPrice,
    required this.status,
    required this.bookingDate,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    this.specialRequest,
  });

  factory Booking.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    // Create a mock document for Hotel
    final hotelData = data['hotel'] as Map<String, dynamic>;
    final mockHotelDoc = _MockDocumentSnapshot(hotelData);
    
    return Booking(
      id: doc.id,
      userId: data['userId'] ?? '',
      hotel: Hotel.fromFirestore(mockHotelDoc),
      room: Room.fromMap(data['room']),
      checkIn: (data['checkIn'] as Timestamp).toDate(),
      checkOut: (data['checkOut'] as Timestamp).toDate(),
      guests: data['guests'] ?? 0,
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      status: data['status'] ?? 'confirmed',
      bookingDate: (data['bookingDate'] as Timestamp).toDate(),
      customerName: data['customerName'] ?? '',
      customerEmail: data['customerEmail'] ?? '',
      customerPhone: data['customerPhone'] ?? '',
      specialRequest: data['specialRequest'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'hotel': hotel.toMap(),
      'room': room.toMap(),
      'checkIn': Timestamp.fromDate(checkIn),
      'checkOut': Timestamp.fromDate(checkOut),
      'guests': guests,
      'totalPrice': totalPrice,
      'status': status,
      'bookingDate': Timestamp.fromDate(bookingDate),
      'customerName': customerName,
      'customerEmail': customerEmail,
      'customerPhone': customerPhone,
      'specialRequest': specialRequest,
    };
  }

  int get nights {
    return checkOut.difference(checkIn).inDays;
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