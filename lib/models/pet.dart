import 'package:equatable/equatable.dart';

class Pet extends Equatable {
  final int id;
  final String name;
  final int age;
  final double price;
  final String image;
  final String breed;
  final String description;
  final String location;
  final String? gender;
  final String? size;
  final String? weight;
  final List<String>? vaccinations;
  final String? healthStatus;
  final bool? spayedNeutered;
  final bool? goodWithKids;
  final bool? goodWithDogs;
  final bool? goodWithCats;
  final String? energyLevel;
  final String? trainingLevel;
  final double? adoptionFee;
  final String? shelterId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isAdopted;
  final bool isFeatured;
  final List<String>? adoptionRequirements;
  final bool isFavorite;

  const Pet({
    required this.id,
    required this.name,
    required this.age,
    required this.price,
    required this.image,
    required this.breed,
    required this.description,
    required this.location,
    this.gender,
    this.size,
    this.weight,
    this.vaccinations,
    this.healthStatus,
    this.spayedNeutered,
    this.goodWithKids,
    this.goodWithDogs,
    this.goodWithCats,
    this.energyLevel,
    this.trainingLevel,
    this.adoptionFee,
    this.shelterId,
    this.createdAt,
    this.updatedAt,
    this.isAdopted = false,
    this.isFeatured = false,
    this.adoptionRequirements,
    this.isFavorite = false,
  });

  Pet copyWith({
    int? id,
    String? name,
    int? age,
    double? price,
    String? image,
    String? breed,
    String? description,
    String? location,
    String? gender,
    String? size,
    String? weight,
    List<String>? vaccinations,
    String? healthStatus,
    bool? spayedNeutered,
    bool? goodWithKids,
    bool? goodWithDogs,
    bool? goodWithCats,
    String? energyLevel,
    String? trainingLevel,
    double? adoptionFee,
    String? shelterId,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isAdopted,
    bool? isFeatured,
    List<String>? adoptionRequirements,
    bool? isFavorite,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      price: price ?? this.price,
      image: image ?? this.image,
      breed: breed ?? this.breed,
      description: description ?? this.description,
      location: location ?? this.location,
      gender: gender ?? this.gender,
      size: size ?? this.size,
      weight: weight ?? this.weight,
      vaccinations: vaccinations ?? this.vaccinations,
      healthStatus: healthStatus ?? this.healthStatus,
      spayedNeutered: spayedNeutered ?? this.spayedNeutered,
      goodWithKids: goodWithKids ?? this.goodWithKids,
      goodWithDogs: goodWithDogs ?? this.goodWithDogs,
      goodWithCats: goodWithCats ?? this.goodWithCats,
      energyLevel: energyLevel ?? this.energyLevel,
      trainingLevel: trainingLevel ?? this.trainingLevel,
      adoptionFee: adoptionFee ?? this.adoptionFee,
      shelterId: shelterId ?? this.shelterId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isAdopted: isAdopted ?? this.isAdopted,
      isFeatured: isFeatured ?? this.isFeatured,
      adoptionRequirements: adoptionRequirements ?? this.adoptionRequirements,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: _parseInt(json['id']) ?? 0,
      name: _parseString(json['name']) ?? 'Unknown',
      age: _parseInt(json['age']) ?? 0,
      price: _parseDouble(json['price'] ?? json['adoption_fee']) ?? 0.0,
      image: _parseString(json['image']) ?? '',
      breed: _parseString(json['breed']) ?? 'Mixed Breed',
      description: _parseString(json['description']) ?? 'No description available',
      location: _parseString(json['location']) ?? 'Unknown Location',
      gender: _parseString(json['gender']),
      size: _parseString(json['size']),
      weight: _parseString(json['weight']),
      vaccinations: _parseStringList(json['vaccinations']),
      healthStatus: _parseString(json['health_status']),
      spayedNeutered: _parseBool(json['spayed_neutered']),
      goodWithKids: _parseBool(json['good_with_kids']),
      goodWithDogs: _parseBool(json['good_with_dogs']),
      goodWithCats: _parseBool(json['good_with_cats']),
      energyLevel: _parseString(json['energy_level']),
      trainingLevel: _parseString(json['training_level']),
      adoptionFee: _parseDouble(json['adoption_fee']),
      shelterId: _parseString(json['shelter_id']),
      createdAt: _parseDateTime(json['created_at']),
      updatedAt: _parseDateTime(json['updated_at']),
      isAdopted: _parseBool(json['is_adopted']) ?? false,
      isFeatured: _parseBool(json['is_featured']) ?? false,
      adoptionRequirements: _parseStringList(json['adoption_requirements']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'price': price,
      'image': image,
      'breed': breed,
      'description': description,
      'location': location,
      'gender': gender,
      'size': size,
      'weight': weight,
      'vaccinations': vaccinations,
      'health_status': healthStatus,
      'spayed_neutered': spayedNeutered,
      'good_with_kids': goodWithKids,
      'good_with_dogs': goodWithDogs,
      'good_with_cats': goodWithCats,
      'energy_level': energyLevel,
      'training_level': trainingLevel,
      'adoption_fee': adoptionFee,
      'shelter_id': shelterId,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'is_adopted': isAdopted,
      'is_featured': isFeatured,
      'adoption_requirements': adoptionRequirements,
      'is_favorite': isFavorite,
    };
  }

  // Helper parsing methods
  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    if (value is double) return value.toInt();
    return null;
  }

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  static String? _parseString(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }

  static bool? _parseBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    if (value is int) return value == 1;
    return null;
  }

  static List<String>? _parseStringList(dynamic value) {
    if (value == null) return null;
    if (value is List) {
      return value.map((item) => item.toString()).toList();
    }
    return null;
  }

  static DateTime? _parseDateTime(dynamic value) {
    if (value == null) return null;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  @override
  List<Object?> get props => [
    id,
    name,
    age,
    price,
    image,
    breed,
    description,
    location,
    gender,
    size,
    weight,
    vaccinations,
    healthStatus,
    spayedNeutered,
    goodWithKids,
    goodWithDogs,
    goodWithCats,
    energyLevel,
    trainingLevel,
    adoptionFee,
    shelterId,
    createdAt,
    updatedAt,
    isAdopted,
    isFeatured,
    adoptionRequirements,
    isFavorite,
  ];
}