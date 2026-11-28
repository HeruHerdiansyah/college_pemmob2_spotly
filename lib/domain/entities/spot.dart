import 'enums.dart';

class Spot {
  const Spot({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.description,
    required this.imageAsset,
    required this.rating,
    required this.reviewCount,
    required this.noiseLevel,
    required this.facilities,
    required this.minPrice,
    required this.maxPrice,
    required this.openingHours,
    required this.isFeatured,
    required this.isPopular,
    required this.hasGroupArea,
  });

  final String id;
  final String name;
  final SpotCategory category;
  final String location;
  final String description;

  final String imageAsset;

  final double rating;
  final int reviewCount;
  final NoiseLevel noiseLevel;
  final Set<Facility> facilities;
  final int minPrice;
  final int maxPrice;
  final String openingHours;
  final bool isFeatured;
  final bool isPopular;
  final bool hasGroupArea;

  bool get isFree => minPrice == 0 && maxPrice == 0;

  bool hasFacility(Facility facility) => facilities.contains(facility);
}
