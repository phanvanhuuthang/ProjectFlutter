import 'package:cloud_firestore/cloud_firestore.dart';

class Attraction {
  final String id;
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final List<String> imageUrls;
  final double rating;
  final int reviews;
  final double price;
  final double entryFee;
  final String openTime;
  final String openingHours;
  final String duration;
  final String bestTime;
  final double latitude;
  final double longitude;
  final String address;
  final List<String> highlights;
  final String tips;
  final List<String> nearbyHotels;

  Attraction({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.imageUrls,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.entryFee,
    required this.openTime,
    required this.openingHours,
    required this.duration,
    required this.bestTime,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.highlights,
    required this.tips,
    required this.nearbyHotels,
  });

  factory Attraction.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Attraction(
      id: doc.id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      price: (data['price'] ?? 0).toDouble(),
      entryFee: (data['entryFee'] ?? data['price'] ?? 0).toDouble(),
      openTime: data['openTime'] ?? '',
      openingHours: data['openingHours'] ?? data['openTime'] ?? '',
      duration: data['duration'] ?? '',
      bestTime: data['bestTime'] ?? '',
      latitude: (data['latitude'] ?? 0).toDouble(),
      longitude: (data['longitude'] ?? 0).toDouble(),
      address: data['address'] ?? data['location'] ?? '',
      highlights: List<String>.from(data['highlights'] ?? []),
      tips: data['tips'] ?? '',
      nearbyHotels: List<String>.from(data['nearbyHotels'] ?? []),
    );
  }

  String? get location => address;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'imageUrls': imageUrls,
      'rating': rating,
      'reviews': reviews,
      'price': price,
      'entryFee': entryFee,
      'openTime': openTime,
      'openingHours': openingHours,
      'duration': duration,
      'bestTime': bestTime,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'highlights': highlights,
      'tips': tips,
      'nearbyHotels': nearbyHotels,
    };
  }
}

// Type alias for consistency
typedef AttractionModel = Attraction;
