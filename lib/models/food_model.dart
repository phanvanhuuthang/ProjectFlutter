import 'package:cloud_firestore/cloud_firestore.dart';

class Food {
  final String id;
  final String name;
  final String category;
  final String type; // 'food' or 'drink'
  final String description;
  final String imageUrl;
  final List<String> imageUrls;
  final double rating;
  final int reviews;
  final String priceRange;
  final double avgPrice;
  final int spicyLevel; // 0-5
  final List<String> taste;
  final List<String> ingredients;
  final List<BestPlace> bestPlaces;
  final String tips;
  final String bestTime;

  Food({
    required this.id,
    required this.name,
    required this.category,
    required this.type,
    required this.description,
    required this.imageUrl,
    required this.imageUrls,
    required this.rating,
    required this.reviews,
    required this.priceRange,
    required this.avgPrice,
    required this.spicyLevel,
    required this.taste,
    required this.ingredients,
    required this.bestPlaces,
    required this.tips,
    required this.bestTime,
  });

  factory Food.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Food(
      id: doc.id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      type: data['type'] ?? 'food',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      priceRange: data['priceRange'] ?? '',
      avgPrice: (data['avgPrice'] ?? 0).toDouble(),
      spicyLevel: data['spicyLevel'] ?? 0,
      taste: List<String>.from(data['taste'] ?? []),
      ingredients: List<String>.from(data['ingredients'] ?? []),
      bestPlaces: (data['bestPlaces'] as List? ?? [])
          .map((place) => BestPlace.fromMap(place))
          .toList(),
      tips: data['tips'] ?? '',
      bestTime: data['bestTime'] ?? '',
    );
  }

  String get restaurantName =>
      bestPlaces.isNotEmpty ? bestPlaces.first.name : '';

  String get location => bestPlaces.isNotEmpty ? bestPlaces.first.address : '';

  double? get price => avgPrice;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'type': type,
      'description': description,
      'imageUrl': imageUrl,
      'imageUrls': imageUrls,
      'rating': rating,
      'reviews': reviews,
      'priceRange': priceRange,
      'avgPrice': avgPrice,
      'spicyLevel': spicyLevel,
      'taste': taste,
      'ingredients': ingredients,
      'bestPlaces': bestPlaces.map((place) => place.toMap()).toList(),
      'tips': tips,
      'bestTime': bestTime,
    };
  }
}

class BestPlace {
  final String name;
  final String address;
  final double rating;
  final String phone;

  BestPlace({
    required this.name,
    required this.address,
    required this.rating,
    this.phone = '',
  });

  factory BestPlace.fromMap(Map<String, dynamic> map) {
    return BestPlace(
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      phone: map['phone'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'rating': rating,
      'phone': phone,
    };
  }
}

// Type alias for consistency
typedef FoodModel = Food;
