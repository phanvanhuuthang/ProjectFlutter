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
    
    return _events.where((event) =>
      event.name.toLowerCase().contains(query.toLowerCase()) ||
      event.description.toLowerCase().contains(query.toLowerCase()) ||
      event.location.toLowerCase().contains(query.toLowerCase())
    ).toList();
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
}