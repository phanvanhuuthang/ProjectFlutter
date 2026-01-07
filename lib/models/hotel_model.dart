import 'package:cloud_firestore/cloud_firestore.dart';

class Hotel {
  final String id;
  final String name;
  final String location;
  final String address;
  final String phone;
  final double rating;
  final int reviews;
  final double price;
  final double pricePerNight;
  final String imageUrl;
  final List<String> imageUrls;
  final List<String> amenities;
  final String description;
  final double latitude;
  final double longitude;
  final List<Room> rooms;
  final List<String> nearbyAttractions;
  final List<String> nearbyFoods;
  final bool isFavorite;

  Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.address,
    required this.phone,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.pricePerNight,
    required this.imageUrl,
    required this.imageUrls,
    required this.amenities,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.rooms,
    required this.nearbyAttractions,
    required this.nearbyFoods,
    this.isFavorite = false,
  });

  factory Hotel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Hotel(
      id: doc.id,
      name: data['name'] ?? '',
      location: data['location'] ?? '',
      address: data['address'] ?? '',
      phone: data['phone'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      price: (data['price'] ?? 0).toDouble(),
      pricePerNight: (data['pricePerNight'] ?? data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      amenities: List<String>.from(data['amenities'] ?? []),
      description: data['description'] ?? '',
      latitude: (data['latitude'] ?? 0).toDouble(),
      longitude: (data['longitude'] ?? 0).toDouble(),
      rooms: (data['rooms'] as List? ?? [])
          .map((room) => Room.fromMap(room))
          .toList(),
      nearbyAttractions: List<String>.from(data['nearbyAttractions'] ?? []),
      nearbyFoods: List<String>.from(data['nearbyFoods'] ?? []),
      isFavorite: data['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'location': location,
      'address': address,
      'phone': phone,
      'rating': rating,
      'reviews': reviews,
      'price': price,
      'pricePerNight': pricePerNight,
      'imageUrl': imageUrl,
      'imageUrls': imageUrls,
      'amenities': amenities,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'rooms': rooms.map((room) => room.toMap()).toList(),
      'nearbyAttractions': nearbyAttractions,
      'nearbyFoods': nearbyFoods,
      'isFavorite': isFavorite,
    };
  }
}

class Room {
  final String id;
  final String name;
  final double price;
  final int capacity;
  final int size;
  final String imageUrl;
  final List<String> amenities;
  final int availableRooms;
  final String bedType;
  final String description;
  final List<String> gallery;

  Room({
    required this.id,
    required this.name,
    required this.price,
    required this.capacity,
    required this.size,
    required this.imageUrl,
    required this.amenities,
    this.availableRooms = 5,
    this.bedType = 'Giường đôi',
    this.description = '',
    this.gallery = const [],
  });

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      capacity: map['capacity'] ?? 0,
      size: map['size'] ?? 0,
      imageUrl: map['imageUrl'] ?? '',
      amenities: List<String>.from(map['amenities'] ?? []),
      availableRooms: map['availableRooms'] ?? 5,
      bedType: map['bedType'] ?? 'Giường đôi',
      description: map['description'] ?? '',
      gallery: List<String>.from(map['gallery'] ?? [map['imageUrl'] ?? '']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'capacity': capacity,
      'size': size,
      'imageUrl': imageUrl,
      'amenities': amenities,
      'availableRooms': availableRooms,
      'bedType': bedType,
      'description': description,
      'gallery': gallery,
    };
  }
}

// Type alias for consistency
typedef HotelModel = Hotel;
