import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/hotel_model.dart';
import '../models/booking_model.dart';
import '../models/attraction_model.dart';
import '../models/food_model.dart';
import '../models/event_model.dart';
import '../models/vehicle_model.dart';
import '../models/rental_model.dart';
import '../utils/constants.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // ==================== HOTELS ====================
  Stream<List<Hotel>> getHotels() {
    return _firestore.collection(AppConstants.hotelsCollection).snapshots().map(
        (snapshot) =>
            snapshot.docs.map((doc) => Hotel.fromFirestore(doc)).toList());
  }

  Future<Hotel?> getHotelById(String hotelId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.hotelsCollection)
          .doc(hotelId)
          .get();
      if (doc.exists) {
        return Hotel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting hotel: $e');
      return null;
    }
  }

  Future<List<Hotel>> searchHotels(String query) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(AppConstants.hotelsCollection)
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: query + '\uf8ff')
          .get();
      return snapshot.docs.map((doc) => Hotel.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error searching hotels: $e');
      return [];
    }
  }

  // ==================== BOOKINGS ====================
  Future<String?> createBooking(Booking booking) async {
    try {
      DocumentReference docRef = await _firestore
          .collection(AppConstants.bookingsCollection)
          .add(booking.toMap());
      return docRef.id;
    } catch (e) {
      print('Error creating booking: $e');
      return null;
    }
  }

  Stream<List<Booking>> getUserBookings(String userId) {
    return _firestore
        .collection(AppConstants.bookingsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('bookingDate', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Booking.fromFirestore(doc)).toList());
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      await _firestore
          .collection(AppConstants.bookingsCollection)
          .doc(bookingId)
          .update({'status': 'cancelled'});
      return true;
    } catch (e) {
      print('Error cancelling booking: $e');
      return false;
    }
  }

  // ==================== ATTRACTIONS ====================
  Future<List<Attraction>> getAttractions() async {
    try {
      QuerySnapshot snapshot =
          await _firestore.collection(AppConstants.attractionsCollection).get();
      return snapshot.docs.map((doc) => Attraction.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error getting attractions: $e');
      return [];
    }
  }

  Future<Attraction?> getAttractionById(String attractionId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.attractionsCollection)
          .doc(attractionId)
          .get();
      if (doc.exists) {
        return Attraction.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting attraction: $e');
      return null;
    }
  }

  Stream<List<Attraction>> getAttractionsStream() {
    return _firestore
        .collection(AppConstants.attractionsCollection)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Attraction.fromFirestore(doc)).toList());
  }

  // ==================== FOODS ====================
  Future<List<Food>> getFoods() async {
    try {
      QuerySnapshot snapshot =
          await _firestore.collection(AppConstants.foodsCollection).get();
      return snapshot.docs.map((doc) => Food.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error getting foods: $e');
      return [];
    }
  }

  Future<Food?> getFoodById(String foodId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.foodsCollection)
          .doc(foodId)
          .get();
      if (doc.exists) {
        return Food.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting food: $e');
      return null;
    }
  }

  Stream<List<Food>> getFoodsStream() {
    return _firestore.collection(AppConstants.foodsCollection).snapshots().map(
        (snapshot) =>
            snapshot.docs.map((doc) => Food.fromFirestore(doc)).toList());
  }

  // ==================== EVENTS ====================
  Future<List<Event>> getEvents() async {
    try {
      QuerySnapshot snapshot =
          await _firestore.collection(AppConstants.eventsCollection).get();
      return snapshot.docs.map((doc) => Event.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error getting events: $e');
      return [];
    }
  }

  Future<Event?> getEventById(String eventId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.eventsCollection)
          .doc(eventId)
          .get();
      if (doc.exists) {
        return Event.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting event: $e');
      return null;
    }
  }

  Stream<List<Event>> getEventsStream() {
    return _firestore.collection(AppConstants.eventsCollection).snapshots().map(
        (snapshot) =>
            snapshot.docs.map((doc) => Event.fromFirestore(doc)).toList());
  }

  // ==================== VEHICLES ====================
  Future<List<Vehicle>> getVehicles() async {
    try {
      QuerySnapshot snapshot =
          await _firestore.collection(AppConstants.vehiclesCollection).get();
      return snapshot.docs.map((doc) => Vehicle.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error getting vehicles: $e');
      return [];
    }
  }

  Future<Vehicle?> getVehicleById(String vehicleId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.vehiclesCollection)
          .doc(vehicleId)
          .get();
      if (doc.exists) {
        return Vehicle.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting vehicle: $e');
      return null;
    }
  }

  Stream<List<Vehicle>> getVehiclesStream() {
    return _firestore
        .collection(AppConstants.vehiclesCollection)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Vehicle.fromFirestore(doc)).toList());
  }

  // ==================== RENTALS ====================
  Future<String?> createRental(Rental rental) async {
    try {
      DocumentReference docRef = await _firestore
          .collection(AppConstants.rentalsCollection)
          .add(rental.toMap());
      return docRef.id;
    } catch (e) {
      print('Error creating rental: $e');
      return null;
    }
  }

  Stream<List<Rental>> getUserRentals(String userId) {
    return _firestore
        .collection(AppConstants.rentalsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('rentalDate', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Rental.fromFirestore(doc)).toList());
  }

  Future<bool> cancelRental(String rentalId) async {
    try {
      await _firestore
          .collection(AppConstants.rentalsCollection)
          .doc(rentalId)
          .update({'status': 'cancelled'});
      return true;
    } catch (e) {
      print('Error cancelling rental: $e');
      return false;
    }
  }

  // ==================== FAVORITES ====================
  Future<void> toggleFavorite(String userId, String itemId) async {
    try {
      DocumentReference userDoc =
          _firestore.collection(AppConstants.usersCollection).doc(userId);
      DocumentSnapshot snapshot = await userDoc.get();

      if (snapshot.exists) {
        List<String> favorites =
            List<String>.from(snapshot.get('favorites') ?? []);

        if (favorites.contains(itemId)) {
          favorites.remove(itemId);
        } else {
          favorites.add(itemId);
        }

        await userDoc.update({'favorites': favorites});
      } else {
        await userDoc.set({
          'favorites': [itemId]
        });
      }
    } catch (e) {
      print('Error toggling favorite: $e');
    }
  }

  Stream<List<String>> getFavorites(String userId) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .snapshots()
        .map((snapshot) {
      if (snapshot.exists) {
        return List<String>.from(snapshot.get('favorites') ?? []);
      }
      return [];
    });
  }

  // ==================== REVIEWS ====================
  Future<bool> addReview(
      String collectionName, String itemId, Map<String, dynamic> review) async {
    try {
      await _firestore
          .collection(collectionName)
          .doc(itemId)
          .collection(AppConstants.reviewsCollection)
          .add(review);
      return true;
    } catch (e) {
      print('Error adding review: $e');
      return false;
    }
  }

  Stream<List<Map<String, dynamic>>> getReviews(
      String collectionName, String itemId) {
    return _firestore
        .collection(collectionName)
        .doc(itemId)
        .collection(AppConstants.reviewsCollection)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }
}
