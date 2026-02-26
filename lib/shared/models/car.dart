import 'package:saah_auto/shared/models/seller.dart';

class Car {
  final String id;
  final String make;
  final String model;
  final int year;
  final double price;
  final int mileage;
  final String transmission; // e.g., 'Automatic', 'Manual'
  final String fuelType; // e.g., 'Petrol', 'Electric', 'Diesel'
  final String location;
  final String imageUrl;
  final bool isVerified;
  final bool isFavorite;
  final String listedTime; // e.g., '2 days ago'
  final String condition; // e.g., 'Used'
  final String description;
  final String engine; // e.g., '2.0L 4-Cyl'
  final Seller seller;
  final List<String> images;

  const Car({
    required this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.price,
    required this.mileage,
    required this.transmission,
    required this.fuelType,
    required this.location,
    required this.imageUrl,
    this.isVerified = false,
    this.isFavorite = false,
    required this.listedTime,
    this.condition = 'Used',
    this.description = '',
    this.engine = '2.0L 4-Cyl',
    this.seller = const Seller(
      name: 'Michael D.',
      imageUrl: 'assets/images/avatar.png', // Placeholder
      rating: 4.8,
      reviewCount: 24,
      isVerified: true,
    ),
    this.images = const [],
  });

  String get title => '$year $make $model';
}
