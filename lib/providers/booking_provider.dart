import 'package:flutter/foundation.dart';
import '../models/booking_model.dart';
import '../models/rental_model.dart';
import '../services/firebase_service.dart';
import '../services/notification_service.dart';

class BookingProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  final NotificationService _notificationService = NotificationService();
  
  List<Booking> _bookings = [];
  List<Rental> _rentals = [];
  bool _isLoading = false;
  String _error = '';

  List<Booking> get bookings => _bookings;
  List<Rental> get rentals => _rentals;
  bool get isLoading => _isLoading;
  String get error => _error;

  // ==================== BOOKINGS ====================
  Future<bool> createBooking(Booking booking) async {
    try {
      _isLoading = true;
      notifyListeners();

      String? bookingId = await _firebaseService.createBooking(booking);
      
      if (bookingId != null) {
        _bookings.add(booking);
        
        // Show notification
        await _notificationService.showBookingNotification(
          booking.hotel.name,
          '${booking.checkIn.day}/${booking.checkIn.month}/${booking.checkIn.year}',
        );
        
        _isLoading = false;
        notifyListeners();
        return true;
      }

      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void loadUserBookings(String userId) {
    _firebaseService.getUserBookings(userId).listen((bookings) {
      _bookings = bookings;
      notifyListeners();
    });
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      bool success = await _firebaseService.cancelBooking(bookingId);
      if (success) {
        int index = _bookings.indexWhere((b) => b.id == bookingId);
        if (index != -1) {
          _bookings[index] = Booking(
            id: _bookings[index].id,
            userId: _bookings[index].userId,
            hotel: _bookings[index].hotel,
            room: _bookings[index].room,
            checkIn: _bookings[index].checkIn,
            checkOut: _bookings[index].checkOut,
            guests: _bookings[index].guests,
            totalPrice: _bookings[index].totalPrice,
            status: 'cancelled',
            bookingDate: _bookings[index].bookingDate,
            customerName: _bookings[index].customerName,
            customerEmail: _bookings[index].customerEmail,
            customerPhone: _bookings[index].customerPhone,
            specialRequest: _bookings[index].specialRequest,
          );
          notifyListeners();
        }
      }
      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    }
  }

  List<Booking> getActiveBookings() {
    return _bookings.where((b) => b.status == 'confirmed').toList();
  }

  List<Booking> getCancelledBookings() {
    return _bookings.where((b) => b.status == 'cancelled').toList();
  }

  // ==================== RENTALS ====================
  Future<bool> createRental(Rental rental) async {
    try {
      _isLoading = true;
      notifyListeners();

      String? rentalId = await _firebaseService.createRental(rental);
      
      if (rentalId != null) {
        _rentals.add(rental);
        
        // Show notification
        await _notificationService.showRentalNotification(
          rental.vehicle.name,
          rental.startDate,
        );
        
        _isLoading = false;
        notifyListeners();
        return true;
      }

      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void loadUserRentals(String userId) {
    _firebaseService.getUserRentals(userId).listen((rentals) {
      _rentals = rentals;
      notifyListeners();
    });
  }

  Future<bool> cancelRental(String rentalId) async {
    try {
      bool success = await _firebaseService.cancelRental(rentalId);
      if (success) {
        int index = _rentals.indexWhere((r) => r.id == rentalId);
        if (index != -1) {
          _rentals[index] = Rental(
            id: _rentals[index].id,
            userId: _rentals[index].userId,
            vehicle: _rentals[index].vehicle,
            rentalDays: _rentals[index].rentalDays,
            startDate: _rentals[index].startDate,
            customerName: _rentals[index].customerName,
            customerPhone: _rentals[index].customerPhone,
            totalPrice: _rentals[index].totalPrice,
            deposit: _rentals[index].deposit,
            status: 'cancelled',
            rentalDate: _rentals[index].rentalDate,
          );
          notifyListeners();
        }
      }
      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    }
  }

  List<Rental> getActiveRentals() {
    return _rentals.where((r) => r.status == 'confirmed').toList();
  }

  List<Rental> getCancelledRentals() {
    return _rentals.where((r) => r.status == 'cancelled').toList();
  }
}