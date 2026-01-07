import 'package:flutter/foundation.dart';
import '../models/event_model.dart';
import '../services/firebase_service.dart';

class EventProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<Event> _events = [];
  bool _isLoading = false;
  String _error = '';

  List<Event> get events => _events;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchEvents() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _events = await _firebaseService.getEvents();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Event?> getEventById(String id) async {
    return await _firebaseService.getEventById(id);
  }

  List<Event> getEventsByCategory(String category) {
    if (category == 'Tất cả') return _events;
    return _events.where((e) => e.category == category).toList();
  }

  List<Event> searchEvents(String query) {
    if (query.isEmpty) return _events;

    return _events
        .where((event) =>
            event.name.toLowerCase().contains(query.toLowerCase()) ||
            event.description.toLowerCase().contains(query.toLowerCase()) ||
            event.location.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  List<Event> getUpcomingEvents() {
    final now = DateTime.now();
    return _events.where((event) {
      return event.endDate.isAfter(now);
    }).toList();
  }

  List<Event> getPastEvents() {
    final now = DateTime.now();
    return _events.where((event) {
      return event.endDate.isBefore(now);
    }).toList();
  }

  List<Event> getOngoingEvents() {
    final now = DateTime.now();
    return _events.where((event) {
      return event.startDate.isBefore(now) && event.endDate.isAfter(now);
    }).toList();
  }

  List<Event> sortByRating() {
    List<Event> sorted = List.from(_events);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted;
  }

  List<Event> sortByDate({bool ascending = true}) {
    List<Event> sorted = List.from(_events);
    sorted.sort((a, b) => ascending
        ? a.startDate.compareTo(b.startDate)
        : b.startDate.compareTo(a.startDate));
    return sorted;
  }

  List<Event> getFreeEvents() {
    return _events.where((e) => e.isFree).toList();
  }

  // ==================== CRUD OPERATIONS ====================

  /// Create a new event
  Future<bool> addEvent(Event event) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      String? eventId = await _firebaseService.createEvent(event);
      if (eventId != null) {
        await fetchEvents();
        return true;
      }
      _error = 'Tạo sự kiện thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi tạo sự kiện: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update an existing event
  Future<bool> updateEvent(String eventId, Map<String, dynamic> data) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.updateEvent(eventId, data);
      if (success) {
        await fetchEvents();
        return true;
      }
      _error = 'Cập nhật sự kiện thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi cập nhật sự kiện: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete an event
  Future<bool> deleteEvent(String eventId) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool success = await _firebaseService.deleteEvent(eventId);
      if (success) {
        _events.removeWhere((event) => event.id == eventId);
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Xóa sự kiện thất bại';
      return false;
    } catch (e) {
      _error = 'Lỗi khi xóa sự kiện: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
