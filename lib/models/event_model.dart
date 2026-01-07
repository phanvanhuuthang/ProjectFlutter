import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String id;
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final List<String> imageUrls;
  final double rating;
  final int reviews;
  final int reviewCount;
  final DateTime startDate;
  final DateTime endDate;
  final String time;
  final String location;
  final String price;
  final double avgPrice;
  final double ticketPrice;
  final bool isFree;
  final int availableTickets;
  final List<String> highlights;
  final List<String> gallery;
  final List<Schedule> schedule;
  final String tips;
  final String? ticketLink;
  final String organizer;
  final String contactPhone;

  Event({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.imageUrls,
    required this.rating,
    required this.reviews,
    required this.reviewCount,
    required this.startDate,
    required this.endDate,
    required this.time,
    required this.location,
    required this.price,
    required this.avgPrice,
    required this.ticketPrice,
    required this.isFree,
    required this.availableTickets,
    required this.highlights,
    required this.gallery,
    required this.schedule,
    required this.tips,
    this.ticketLink,
    required this.organizer,
    required this.contactPhone,
  });

  factory Event.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    DateTime parseDate(dynamic value) {
      if (value == null) return DateTime.now();
      if (value is Timestamp) return value.toDate();
      if (value is String && value.isNotEmpty) {
        try {
          return DateTime.parse(value);
        } catch (_) {
          return DateTime.now();
        }
      }
      return DateTime.now();
    }

    return Event(
      id: doc.id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      reviewCount: data['reviewCount'] ?? data['reviews'] ?? 0,
      startDate: parseDate(data['startDate']),
      endDate: parseDate(data['endDate']),
      time: data['time'] ?? '',
      location: data['location'] ?? '',
      price: data['price']?.toString() ?? '',
      avgPrice: (data['avgPrice'] ?? 0).toDouble(),
      ticketPrice: (data['ticketPrice'] ?? data['avgPrice'] ?? 0).toDouble(),
      isFree: data['isFree'] ?? (data['avgPrice'] ?? 0) == 0,
      availableTickets: data['availableTickets'] ?? 100,
      highlights: List<String>.from(data['highlights'] ?? []),
      gallery: List<String>.from(data['gallery'] ?? data['imageUrls'] ?? []),
      schedule: (data['schedule'] is List)
          ? (data['schedule'] as List)
              .map((s) => s is Map<String, dynamic>
                  ? Schedule.fromMap(s)
                  : Schedule(time: s.toString(), activity: '', date: ''))
              .toList()
          : [],
      tips: data['tips'] ?? '',
      ticketLink: data['ticketLink'],
      organizer: data['organizer'] ?? 'Ban tổ chức sự kiện Huế',
      contactPhone: data['contactPhone'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'imageUrls': imageUrls,
      'rating': rating,
      'reviews': reviews,
      'reviewCount': reviewCount,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'time': time,
      'location': location,
      'price': price,
      'avgPrice': avgPrice,
      'ticketPrice': ticketPrice,
      'isFree': isFree,
      'availableTickets': availableTickets,
      'highlights': highlights,
      'gallery': gallery,
      'schedule': schedule.map((s) => s.toMap()).toList(),
      'tips': tips,
      'ticketLink': ticketLink,
      'organizer': organizer,
      'contactPhone': contactPhone,
    };
  }
}

class Schedule {
  final String time;
  final String activity;
  final String date;
  Schedule({
    required this.time,
    required this.activity,
    required this.date,
  });
  factory Schedule.fromMap(Map<String, dynamic> map) {
    return Schedule(
      time: map['time'] ?? '',
      activity: map['activity'] ?? '',
      date: map['date'] ?? '',
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'time': time,
      'activity': activity,
      'date': date,
    };
  }
}

// Type alias for consistency
typedef EventModel = Event;
