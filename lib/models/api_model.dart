import 'pet.dart';

class ApiResponse {
  final List<Pet> pets;
  final int totalCount;
  final Map<String, dynamic>? metadata;

  const ApiResponse({
    required this.pets,
    required this.totalCount,
    this.metadata,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    final petsList = json['pets'] as List<dynamic>? ?? [];

    return ApiResponse(
      pets: petsList
          .map((petJson) => Pet.fromJson(petJson as Map<String, dynamic>))
          .toList(),
      totalCount: json['total_count'] ?? petsList.length,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }
}

class PetSearchRequest {
  final String? query;
  final String? breed;
  final String? location;
  final int? minAge;
  final int? maxAge;
  final double? minPrice;
  final double? maxPrice;

  const PetSearchRequest({
    this.query,
    this.breed,
    this.location,
    this.minAge,
    this.maxAge,
    this.minPrice,
    this.maxPrice,
  });
}