import 'package:cloud_firestore/cloud_firestore.dart';

class VehicleModel {
  final String id;
  final String name;
  final String type; // 'car', 'motorbike', 'bicycle', 'tour_bus', etc.
  final String category;
  final String description;
  final String imageUrl;
  final List<String> images;
  final double pricePerDay;
  final double rating;
  final int reviews;
  final int reviewCount;
  final String brand;
  final String color;
  final int seats;
  final String? transmission; // 'Manual', 'Automatic', or null for bikes
  final String fuelType;
  final int year;
  final List<String> features;
  final int availableCount;
  final bool isAvailable;
  final String? licensePlate;
  final double deposit;
  final String condition;
  final List<String> requirements;
  final String location;
  final String ownerName;
  final String ownerPhone;

  VehicleModel({
    required this.id,
    required this.name,
    required this.type,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.images,
    required this.pricePerDay,
    required this.rating,
    required this.reviews,
    required this.reviewCount,
    required this.brand,
    required this.color,
    required this.seats,
    this.transmission,
    required this.fuelType,
    required this.year,
    required this.features,
    required this.availableCount,
    required this.isAvailable,
    this.licensePlate,
    required this.deposit,
    required this.condition,
    required this.requirements,
    required this.location,
    required this.ownerName,
    required this.ownerPhone,
  });

  factory VehicleModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return VehicleModel(
      id: doc.id,
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      images: List<String>.from(data['images'] ?? []),
      pricePerDay: (data['pricePerDay'] ?? 0).toDouble(),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      reviewCount: data['reviewCount'] ?? data['reviews'] ?? 0,
      brand: data['brand'] ?? '',
      color: data['color'] ?? '',
      seats: data['seats'] ?? 0,
      transmission: data['transmission'],
      fuelType: data['fuelType'] ?? 'Xăng',
      year: data['year'] ?? DateTime.now().year,
      features: List<String>.from(data['features'] ?? []),
      availableCount: data['availableCount'] ?? 0,
      isAvailable: data['isAvailable'] ?? true,
      licensePlate: data['licensePlate'],
      deposit: (data['deposit'] ?? 0).toDouble(),
      condition: data['condition'] ?? '',
      requirements: List<String>.from(data['requirements'] ?? []),
      location: data['location'] ?? '',
      ownerName: data['ownerName'] ?? 'Chủ xe',
      ownerPhone: data['ownerPhone'] ?? '',
    );
  }

  factory VehicleModel.fromMap(Map<String, dynamic> data) {
    return VehicleModel(
      id: '', // Will be assigned by Firestore
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      images: List<String>.from(data['images'] ?? []),
      pricePerDay: (data['pricePerDay'] ?? 0).toDouble(),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      reviewCount: data['reviewCount'] ?? data['reviews'] ?? 0,
      brand: data['brand'] ?? '',
      color: data['color'] ?? '',
      seats: data['seats'] ?? 0,
      transmission: data['transmission'],
      fuelType: data['fuelType'] ?? 'Xăng',
      year: data['year'] ?? DateTime.now().year,
      features: List<String>.from(data['features'] ?? []),
      availableCount: data['availableCount'] ?? 0,
      isAvailable: data['isAvailable'] ?? true,
      licensePlate: data['licensePlate'],
      deposit: (data['deposit'] ?? 0).toDouble(),
      condition: data['condition'] ?? '',
      requirements: List<String>.from(data['requirements'] ?? []),
      location: data['location'] ?? '',
      ownerName: data['ownerName'] ?? 'Chủ xe',
      ownerPhone: data['ownerPhone'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'type': type,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'images': images,
      'pricePerDay': pricePerDay,
      'rating': rating,
      'reviews': reviews,
      'reviewCount': reviewCount,
      'brand': brand,
      'color': color,
      'seats': seats,
      'transmission': transmission,
      'fuelType': fuelType,
      'year': year,
      'features': features,
      'availableCount': availableCount,
      'isAvailable': isAvailable,
      'licensePlate': licensePlate,
      'deposit': deposit,
      'condition': condition,
      'requirements': requirements,
      'location': location,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
    };
  }

  // Convert VehicleModel to Vehicle for rental
  Vehicle toVehicle() {
    return Vehicle(
      id: id,
      name: name,
      type: type,
      category: category,
      description: description,
      imageUrl: imageUrl,
      images: images,
      pricePerDay: pricePerDay,
      rating: rating,
      reviews: reviews,
      reviewCount: reviewCount,
      brand: brand,
      color: color,
      seats: seats,
      transmission: transmission,
      fuelType: fuelType,
      year: year,
      features: features,
      availableCount: availableCount,
      isAvailable: isAvailable,
      licensePlate: licensePlate,
      deposit: deposit,
      condition: condition,
      requirements: requirements,
      location: location,
      ownerName: ownerName,
      ownerPhone: ownerPhone,
    );
  }
}

// Vehicle class for rental purposes
class Vehicle {
  final String id;
  final String name;
  final String type;
  final String category;
  final String description;
  final String imageUrl;
  final List<String> images;
  final double pricePerDay;
  final double rating;
  final int reviews;
  final int reviewCount;
  final String brand;
  final String color;
  final int seats;
  final String? transmission;
  final String fuelType;
  final int year;
  final List<String> features;
  final int availableCount;
  final bool isAvailable;
  final String? licensePlate;
  final double deposit;
  final String condition;
  final List<String> requirements;
  final String location;
  final String ownerName;
  final String ownerPhone;

  Vehicle({
    required this.id,
    required this.name,
    required this.type,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.images,
    required this.pricePerDay,
    required this.rating,
    required this.reviews,
    required this.reviewCount,
    required this.brand,
    required this.color,
    required this.seats,
    this.transmission,
    required this.fuelType,
    required this.year,
    required this.features,
    required this.availableCount,
    required this.isAvailable,
    this.licensePlate,
    required this.deposit,
    required this.condition,
    required this.requirements,
    required this.location,
    required this.ownerName,
    required this.ownerPhone,
  });

  factory Vehicle.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Vehicle(
      id: doc.id,
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      images: List<String>.from(data['images'] ?? []),
      pricePerDay: (data['pricePerDay'] ?? 0).toDouble(),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      reviewCount: data['reviewCount'] ?? data['reviews'] ?? 0,
      brand: data['brand'] ?? '',
      color: data['color'] ?? '',
      seats: data['seats'] ?? 0,
      transmission: data['transmission'],
      fuelType: data['fuelType'] ?? 'Xăng',
      year: data['year'] ?? DateTime.now().year,
      features: List<String>.from(data['features'] ?? []),
      availableCount: data['availableCount'] ?? 0,
      isAvailable: data['isAvailable'] ?? true,
      licensePlate: data['licensePlate'],
      deposit: (data['deposit'] ?? 0).toDouble(),
      condition: data['condition'] ?? '',
      requirements: List<String>.from(data['requirements'] ?? []),
      location: data['location'] ?? '',
      ownerName: data['ownerName'] ?? 'Chủ xe',
      ownerPhone: data['ownerPhone'] ?? '',
    );
  }

  factory Vehicle.fromMap(Map<String, dynamic> data) {
    return Vehicle(
      id: '', // Will be assigned by Firestore
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      images: List<String>.from(data['images'] ?? []),
      pricePerDay: (data['pricePerDay'] ?? 0).toDouble(),
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      reviewCount: data['reviewCount'] ?? data['reviews'] ?? 0,
      brand: data['brand'] ?? '',
      color: data['color'] ?? '',
      seats: data['seats'] ?? 0,
      transmission: data['transmission'],
      fuelType: data['fuelType'] ?? 'Xăng',
      year: data['year'] ?? DateTime.now().year,
      features: List<String>.from(data['features'] ?? []),
      availableCount: data['availableCount'] ?? 0,
      isAvailable: data['isAvailable'] ?? true,
      licensePlate: data['licensePlate'],
      deposit: (data['deposit'] ?? 0).toDouble(),
      condition: data['condition'] ?? '',
      requirements: List<String>.from(data['requirements'] ?? []),
      location: data['location'] ?? '',
      ownerName: data['ownerName'] ?? 'Chủ xe',
      ownerPhone: data['ownerPhone'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'images': images,
      'pricePerDay': pricePerDay,
      'rating': rating,
      'reviews': reviews,
      'reviewCount': reviewCount,
      'brand': brand,
      'color': color,
      'seats': seats,
      'transmission': transmission,
      'fuelType': fuelType,
      'year': year,
      'features': features,
      'availableCount': availableCount,
      'isAvailable': isAvailable,
      'licensePlate': licensePlate,
      'deposit': deposit,
      'condition': condition,
      'requirements': requirements,
      'location': location,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
    };
  }
}
