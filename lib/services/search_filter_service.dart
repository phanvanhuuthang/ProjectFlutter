import '../models/hotel_model.dart';
import '../models/attraction_model.dart';
import '../models/food_model.dart';
import '../models/event_model.dart';
import '../models/vehicle_model.dart';

/// Service for searching and filtering different types of items
class SearchFilterService {
  // ==================== HOTELS ====================

  /// Search hotels by name, location, address
  static List<Hotel> searchHotels(List<Hotel> hotels, String query) {
    if (query.isEmpty) return hotels;

    final lowerQuery = query.toLowerCase();
    return hotels.where((hotel) {
      return hotel.name.toLowerCase().contains(lowerQuery) ||
          hotel.location.toLowerCase().contains(lowerQuery) ||
          hotel.address.toLowerCase().contains(lowerQuery) ||
          hotel.amenities.any((a) => a.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  /// Filter hotels by price range
  static List<Hotel> filterHotelsByPrice(
    List<Hotel> hotels,
    double minPrice,
    double maxPrice,
  ) {
    return hotels.where((hotel) {
      return hotel.price >= minPrice && hotel.price <= maxPrice;
    }).toList();
  }

  /// Filter hotels by rating
  static List<Hotel> filterHotelsByRating(
      List<Hotel> hotels, double minRating) {
    return hotels.where((hotel) => hotel.rating >= minRating).toList();
  }

  /// Sort hotels by price
  static List<Hotel> sortHotelsByPrice(List<Hotel> hotels, bool ascending) {
    final sorted = List<Hotel>.from(hotels);
    sorted.sort((a, b) =>
        ascending ? a.price.compareTo(b.price) : b.price.compareTo(a.price));
    return sorted;
  }

  /// Sort hotels by rating
  static List<Hotel> sortHotelsByRating(List<Hotel> hotels) {
    final sorted = List<Hotel>.from(hotels);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  // ==================== ATTRACTIONS ====================

  /// Search attractions by name, category, address
  static List<Attraction> searchAttractions(
    List<Attraction> attractions,
    String query,
  ) {
    if (query.isEmpty) return attractions;

    final lowerQuery = query.toLowerCase();
    return attractions.where((attraction) {
      return attraction.name.toLowerCase().contains(lowerQuery) ||
          attraction.category.toLowerCase().contains(lowerQuery) ||
          attraction.address.toLowerCase().contains(lowerQuery) ||
          attraction.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  /// Filter attractions by category
  static List<Attraction> filterAttractionsByCategory(
    List<Attraction> attractions,
    String category,
  ) {
    if (category.isEmpty || category == 'Tất cả') return attractions;
    return attractions.where((a) => a.category == category).toList();
  }

  /// Filter attractions by price range
  static List<Attraction> filterAttractionsByPrice(
    List<Attraction> attractions,
    double minPrice,
    double maxPrice,
  ) {
    return attractions.where((attraction) {
      final price = attraction.entryFee;
      return price >= minPrice && price <= maxPrice;
    }).toList();
  }

  /// Filter attractions by rating
  static List<Attraction> filterAttractionsByRating(
    List<Attraction> attractions,
    double minRating,
  ) {
    return attractions.where((a) => a.rating >= minRating).toList();
  }

  /// Sort attractions by rating
  static List<Attraction> sortAttractionsByRating(
      List<Attraction> attractions) {
    final sorted = List<Attraction>.from(attractions);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  /// Sort attractions by price
  static List<Attraction> sortAttractionsByPrice(
    List<Attraction> attractions,
    bool ascending,
  ) {
    final sorted = List<Attraction>.from(attractions);
    sorted.sort((a, b) => ascending
        ? a.entryFee.compareTo(b.entryFee)
        : b.entryFee.compareTo(a.entryFee));
    return sorted;
  }

  // ==================== FOODS ====================

  /// Search foods by name, category, type
  static List<Food> searchFoods(List<Food> foods, String query) {
    if (query.isEmpty) return foods;

    final lowerQuery = query.toLowerCase();
    return foods.where((food) {
      return food.name.toLowerCase().contains(lowerQuery) ||
          food.category.toLowerCase().contains(lowerQuery) ||
          food.type.toLowerCase().contains(lowerQuery) ||
          food.description.toLowerCase().contains(lowerQuery) ||
          food.ingredients.any((i) => i.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  /// Filter foods by category
  static List<Food> filterFoodsByCategory(List<Food> foods, String category) {
    if (category.isEmpty || category == 'Tất cả') return foods;
    return foods.where((f) => f.category == category).toList();
  }

  /// Filter foods by type (food/drink)
  static List<Food> filterFoodsByType(List<Food> foods, String type) {
    if (type.isEmpty || type == 'Tất cả') return foods;
    return foods.where((f) => f.type == type).toList();
  }

  /// Filter foods by spicy level
  static List<Food> filterFoodsBySpicyLevel(
    List<Food> foods,
    int maxSpicyLevel,
  ) {
    return foods.where((f) => f.spicyLevel <= maxSpicyLevel).toList();
  }

  /// Filter foods by price range
  static List<Food> filterFoodsByPrice(
    List<Food> foods,
    double minPrice,
    double maxPrice,
  ) {
    return foods.where((food) {
      final price = food.avgPrice;
      return price >= minPrice && price <= maxPrice;
    }).toList();
  }

  /// Filter foods by rating
  static List<Food> filterFoodsByRating(List<Food> foods, double minRating) {
    return foods.where((f) => f.rating >= minRating).toList();
  }

  /// Sort foods by rating
  static List<Food> sortFoodsByRating(List<Food> foods) {
    final sorted = List<Food>.from(foods);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  /// Sort foods by price
  static List<Food> sortFoodsByPrice(List<Food> foods, bool ascending) {
    final sorted = List<Food>.from(foods);
    sorted.sort((a, b) => ascending
        ? a.avgPrice.compareTo(b.avgPrice)
        : b.avgPrice.compareTo(a.avgPrice));
    return sorted;
  }

  // ==================== EVENTS ====================

  /// Search events by name, category, location
  static List<Event> searchEvents(List<Event> events, String query) {
    if (query.isEmpty) return events;

    final lowerQuery = query.toLowerCase();
    return events.where((event) {
      return event.name.toLowerCase().contains(lowerQuery) ||
          event.category.toLowerCase().contains(lowerQuery) ||
          event.location.toLowerCase().contains(lowerQuery) ||
          event.description.toLowerCase().contains(lowerQuery) ||
          event.organizer.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  /// Filter events by category
  static List<Event> filterEventsByCategory(
    List<Event> events,
    String category,
  ) {
    if (category.isEmpty || category == 'Tất cả') return events;
    return events.where((e) => e.category == category).toList();
  }

  /// Filter events by date range
  static List<Event> filterEventsByDateRange(
    List<Event> events,
    DateTime? startDate,
    DateTime? endDate,
  ) {
    return events.where((event) {
      if (startDate != null && event.endDate.isBefore(startDate)) {
        return false;
      }
      if (endDate != null && event.startDate.isAfter(endDate)) {
        return false;
      }
      return true;
    }).toList();
  }

  /// Filter events by price (free or paid)
  static List<Event> filterEventsByPrice(
    List<Event> events,
    bool freeOnly,
  ) {
    if (!freeOnly) return events;
    return events.where((e) => e.isFree).toList();
  }

  /// Filter events by rating
  static List<Event> filterEventsByRating(
      List<Event> events, double minRating) {
    return events.where((e) => e.rating >= minRating).toList();
  }

  /// Sort events by date
  static List<Event> sortEventsByDate(List<Event> events, bool ascending) {
    final sorted = List<Event>.from(events);
    sorted.sort((a, b) => ascending
        ? a.startDate.compareTo(b.startDate)
        : b.startDate.compareTo(a.startDate));
    return sorted;
  }

  /// Sort events by rating
  static List<Event> sortEventsByRating(List<Event> events) {
    final sorted = List<Event>.from(events);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  /// Sort events by ticket price
  static List<Event> sortEventsByPrice(List<Event> events, bool ascending) {
    final sorted = List<Event>.from(events);
    sorted.sort((a, b) => ascending
        ? a.ticketPrice.compareTo(b.ticketPrice)
        : b.ticketPrice.compareTo(a.ticketPrice));
    return sorted;
  }

  // ==================== VEHICLES ====================

  /// Search vehicles by name, type, brand
  static List<VehicleModel> searchVehicles(
    List<VehicleModel> vehicles,
    String query,
  ) {
    if (query.isEmpty) return vehicles;

    final lowerQuery = query.toLowerCase();
    return vehicles.where((vehicle) {
      return vehicle.name.toLowerCase().contains(lowerQuery) ||
          vehicle.type.toLowerCase().contains(lowerQuery) ||
          vehicle.brand.toLowerCase().contains(lowerQuery) ||
          vehicle.category.toLowerCase().contains(lowerQuery) ||
          vehicle.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  /// Filter vehicles by type
  static List<VehicleModel> filterVehiclesByType(
    List<VehicleModel> vehicles,
    String type,
  ) {
    if (type.isEmpty || type == 'Tất cả') return vehicles;
    return vehicles.where((v) => v.type == type || v.category == type).toList();
  }

  /// Filter vehicles by price range
  static List<VehicleModel> filterVehiclesByPrice(
    List<VehicleModel> vehicles,
    double minPrice,
    double maxPrice,
  ) {
    return vehicles.where((vehicle) {
      final price = vehicle.pricePerDay;
      return price >= minPrice && price <= maxPrice;
    }).toList();
  }

  /// Filter vehicles by seats
  static List<VehicleModel> filterVehiclesBySeats(
    List<VehicleModel> vehicles,
    int minSeats,
  ) {
    return vehicles.where((v) => v.seats >= minSeats).toList();
  }

  /// Filter vehicles by availability
  static List<VehicleModel> filterVehiclesByAvailability(
    List<VehicleModel> vehicles,
  ) {
    return vehicles
        .where((v) => v.isAvailable && v.availableCount > 0)
        .toList();
  }

  /// Filter vehicles by rating
  static List<VehicleModel> filterVehiclesByRating(
    List<VehicleModel> vehicles,
    double minRating,
  ) {
    return vehicles.where((v) => v.rating >= minRating).toList();
  }

  /// Sort vehicles by price
  static List<VehicleModel> sortVehiclesByPrice(
    List<VehicleModel> vehicles,
    bool ascending,
  ) {
    final sorted = List<VehicleModel>.from(vehicles);
    sorted.sort((a, b) => ascending
        ? a.pricePerDay.compareTo(b.pricePerDay)
        : b.pricePerDay.compareTo(a.pricePerDay));
    return sorted;
  }

  /// Sort vehicles by rating
  static List<VehicleModel> sortVehiclesByRating(List<VehicleModel> vehicles) {
    final sorted = List<VehicleModel>.from(vehicles);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }
}
