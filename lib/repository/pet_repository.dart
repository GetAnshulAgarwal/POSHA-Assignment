import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/api_model.dart';
import '../models/pet.dart';

class PetRepository {
  final http.Client _httpClient;

  PetRepository({http.Client? httpClient}) : _httpClient = httpClient ?? http.Client();

  // Fetch all pets from Mocki.io API
  Future<List<Pet>> fetchPets() async {
    try {
      print('Fetching pets from: ${ApiConfig.baseUrl}'); // Debug log

      final response = await _httpClient.get(
        Uri.parse(ApiConfig.baseUrl),
        headers: ApiConfig.defaultHeaders,
      ).timeout(ApiConfig.connectTimeout);

      print('Response status: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body.substring(0, response.body.length > 200 ? 200 : response.body.length)}...'); // Debug log (truncated)

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        final apiResponse = ApiResponse.fromJson(jsonData);
        return apiResponse.pets;
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } on SocketException {
      throw Exception('No internet connection. Please check your network.');
    } on HttpException {
      throw Exception('Server error. Please try again later.');
    } on FormatException catch (e) {
      throw Exception('Invalid data format: $e');
    } catch (e) {
      throw Exception('Failed to fetch pets: $e');
    }
  }

  // Search pets locally (since Mocki.io is static)
  Future<List<Pet>> searchPets(PetSearchRequest request) async {
    try {
      // First, fetch all pets
      final allPets = await fetchPets();

      // Filter pets based on search criteria
      List<Pet> filteredPets = allPets;

      // Apply search query filter
      if (request.query != null && request.query!.isNotEmpty) {
        final query = request.query!.toLowerCase();
        filteredPets = filteredPets.where((pet) {
          return pet.name.toLowerCase().contains(query) ||
              pet.breed.toLowerCase().contains(query) ||
              pet.description.toLowerCase().contains(query) ||
              pet.location.toLowerCase().contains(query);
        }).toList();
      }

      // Apply breed filter
      if (request.breed != null && request.breed!.isNotEmpty) {
        final breed = request.breed!.toLowerCase();
        filteredPets = filteredPets.where((pet) {
          return pet.breed.toLowerCase().contains(breed);
        }).toList();
      }

      // Apply location filter
      if (request.location != null && request.location!.isNotEmpty) {
        final location = request.location!.toLowerCase();
        filteredPets = filteredPets.where((pet) {
          return pet.location.toLowerCase().contains(location);
        }).toList();
      }

      // Apply age filters
      if (request.minAge != null) {
        filteredPets = filteredPets.where((pet) => pet.age >= request.minAge!).toList();
      }
      if (request.maxAge != null) {
        filteredPets = filteredPets.where((pet) => pet.age <= request.maxAge!).toList();
      }

      // Apply price filters
      if (request.minPrice != null) {
        filteredPets = filteredPets.where((pet) => pet.price >= request.minPrice!).toList();
      }
      if (request.maxPrice != null) {
        filteredPets = filteredPets.where((pet) => pet.price <= request.maxPrice!).toList();
      }

      // Only return non-adopted pets
      filteredPets = filteredPets.where((pet) => !pet.isAdopted).toList();

      print('Search completed. Found ${filteredPets.length} pets'); // Debug log

      return filteredPets;
    } catch (e) {
      throw Exception('Search failed: $e');
    }
  }

  // Get featured pets
  Future<List<Pet>> fetchFeaturedPets() async {
    try {
      final allPets = await fetchPets();
      return allPets.where((pet) => pet.isFeatured && !pet.isAdopted).toList();
    } catch (e) {
      throw Exception('Failed to fetch featured pets: $e');
    }
  }

  // Get single pet by ID
  Future<Pet> getPetById(int id) async {
    try {
      final allPets = await fetchPets();
      final pet = allPets.firstWhere(
            (p) => p.id == id,
        orElse: () => throw Exception('Pet not found'),
      );
      return pet;
    } catch (e) {
      throw Exception('Failed to fetch pet details: $e');
    }
  }

  // Get pets by breed
  Future<List<Pet>> getPetsByBreed(String breed) async {
    try {
      final allPets = await fetchPets();
      return allPets
          .where((pet) =>
      pet.breed.toLowerCase().contains(breed.toLowerCase()) &&
          !pet.isAdopted)
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch pets by breed: $e');
    }
  }

  // Get pets by location
  Future<List<Pet>> getPetsByLocation(String location) async {
    try {
      final allPets = await fetchPets();
      return allPets
          .where((pet) =>
      pet.location.toLowerCase().contains(location.toLowerCase()) &&
          !pet.isAdopted)
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch pets by location: $e');
    }
  }

  // Dispose of the HTTP client
  void dispose() {
    _httpClient.close();
  }
}