import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart ';
class Rent{
   Rent(
      {
        this.id,
        required this.userId,
        required this.title,
        required this.price,
        required this.bedroom,
        required this.bathroom,
        required this.area,
        required this.floorLevel,
        required this.imagePaths,
        required this.latitude,
        required this.longitude,
        required this.isPrivate,
        required this.createdAt,
      }
      );
  final String? id;
  final String userId;
  final String title;
  final String price;
  final int bedroom;
  final int bathroom;
  final int area;
  final int floorLevel;
  final List<String> imagePaths ;
  final double latitude;
  final double longitude;
  final bool isPrivate;
  final DateTime createdAt;

  get location => null;

  Rent copyWith({bool? isPrivate}) {
    return Rent(
      id: id,
      userId: userId,
      title: title,
      price: price,
      bedroom: bedroom,
      bathroom: bathroom,
      area: area,
      floorLevel: floorLevel,
      imagePaths: imagePaths,
      latitude: latitude,
      longitude: longitude,
      createdAt: createdAt,
      isPrivate: isPrivate ?? this.isPrivate,
    );
  }
   Rent copyWithUI({
     String? id,
     String? userId,
     String? title,
     String? price,
     int? bedroom,
     int? bathroom,
     int? area,
     int? floorLevel,
     List<String>? imagePaths,
     double? latitude,
     double? longitude,
     bool? isPrivate,
     DateTime? createdAt,
   }) {
     return Rent(
       id: id ?? this.id,
       userId: userId ?? this.userId,
       title: title ?? this.title,
       price: price ?? this.price,
       bedroom: bedroom ?? this.bedroom,
       bathroom: bathroom ?? this.bathroom,
       area: area ?? this.area,
       floorLevel: floorLevel ?? this.floorLevel,
       imagePaths: imagePaths ?? this.imagePaths,
       latitude: latitude ?? this.latitude,
       longitude: longitude ?? this.longitude,
       isPrivate: isPrivate ?? this.isPrivate,
       createdAt: createdAt ?? this.createdAt,
     );
   }


}
final List<Rent> rents = [
  Rent(
    id:"rent_001",
    userId:"2",
    title: "Modern Condo",
    price: "280 USD",
    bedroom: 2,
    bathroom: 1,
    area: 75,
    floorLevel: 5,
    imagePaths: [
      "assets/images/condo1.jpg",
      "assets/images/condo2.jpg",
    ],
    latitude: 11.5564,
    longitude: 104.9282,
    isPrivate: true,
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
  Rent(
    id:"rent_002",
    userId:"2",
    title: "Family House",
    price: "180 USD",
    bedroom: 3,
    bathroom: 2,
    area: 120,
    floorLevel: 1,
    imagePaths: [
      "assets/images/house1.jpg",
      "assets/images/house2.jpg",
    ],
    latitude: 11.5500,
    longitude: 104.9300,
    isPrivate: true,
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
  ),
  Rent(
    id:"rent_003",
    userId:"2",
    title: "Two-Storey House",
    price: "350 USD",
    bedroom: 4,
    bathroom: 3,
    area: 160,
    floorLevel: 2,
    imagePaths: [
      "assets/images/house3.jpg",
    ],
    latitude: 11.5602,
    longitude: 104.9255,
    isPrivate: true,
    createdAt: DateTime.now().subtract(const Duration(days: 10)),
  ),
  Rent(
    id:"rent_004",
    userId:"3",
    title: "Luxury Apartment",
    price: "500 USD",
    bedroom: 1,
    bathroom: 1,
    area: 60,
    floorLevel: 12,
    imagePaths: [
      "assets/images/apartment1.jpg",
      "assets/images/apartment2.jpg",
    ],
    latitude: 11.5650,
    longitude: 104.9400,
    isPrivate: true,
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Rent(
    id:"rent_005",
    userId:"3",
    title: "Apartment 3 door",
    price: "500 USD",
    bedroom: 1,
    bathroom: 1,
    area: 60,
    floorLevel: 12,
    imagePaths: [
      "assets/images/apartment1.jpg",
      "assets/images/apartment2.jpg",
    ],
    latitude: 11.5650,
    longitude: 104.9400,
    isPrivate: true,
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
];