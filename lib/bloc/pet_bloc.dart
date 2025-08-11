import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/api_model.dart';
import '../models/pet.dart';
import '../repository/pet_repository.dart';
import 'pet_event.dart';
import 'pet_state.dart';

class PetBloc extends Bloc<PetEvent, PetState> {
  final PetRepository petRepository;
  List<Pet> _allPets = [];
  List<Pet> _favoritePets = [];
  List<Pet> _adoptedPets = [];
  List<Pet> _featuredPets = [];

  PetBloc({required this.petRepository}) : super(PetInitial()) {
    on<LoadPets>(_onLoadPets);
    on<SearchPets>(_onSearchPets);
    on<ToggleFavorite>(_onToggleFavorite);
    on<AdoptPet>(_onAdoptPet);
    on<RefreshPets>(_onRefreshPets);

    _loadPersistedData();
  }

  void _onLoadPets(LoadPets event, Emitter<PetState> emit) async {
    emit(PetLoading());
    try {
      print('Loading pets...'); // Debug log

      final pets = await petRepository.fetchPets();
      print('Loaded ${pets.length} pets from API'); // Debug log

      _allPets = _updatePetStates(pets);

      // Load featured pets
      _featuredPets = _allPets.where((pet) => pet.isFeatured).toList();

      emit(PetLoaded(
        pets: _allPets,
        favoritePets: _favoritePets,
        adoptedPets: _adoptedPets,
        featuredPets: _featuredPets,
      ));
    } catch (e) {
      print('Error loading pets: $e'); // Debug log
      emit(PetError('Failed to load pets: $e'));
    }
  }

  void _onSearchPets(SearchPets event, Emitter<PetState> emit) async {
    emit(PetLoading());
    try {
      print('Searching pets with query: "${event.query}"'); // Debug log

      final searchRequest = PetSearchRequest(query: event.query);
      final pets = await petRepository.searchPets(searchRequest);

      print('Found ${pets.length} pets matching search criteria'); // Debug log

      final filteredPets = _updatePetStates(pets);

      emit(PetLoaded(
        pets: filteredPets,
        favoritePets: _favoritePets,
        adoptedPets: _adoptedPets,
        featuredPets: _featuredPets,
      ));
    } catch (e) {
      print('Error searching pets: $e'); // Debug log
      emit(PetError('Search failed: $e'));
    }
  }

  void _onToggleFavorite(ToggleFavorite event, Emitter<PetState> emit) async {
    final pet = event.pet;
    final isFavorite = _favoritePets.any((p) => p.id == pet.id);

    if (isFavorite) {
      _favoritePets.removeWhere((p) => p.id == pet.id);
      print('Removed ${pet.name} from favorites'); // Debug log
    } else {
      _favoritePets.add(pet.copyWith(isFavorite: true));
      print('Added ${pet.name} to favorites'); // Debug log
    }

    _allPets = _updatePetStates(_allPets);
    await _saveFavorites();

    emit(PetLoaded(
      pets: _allPets,
      favoritePets: _favoritePets,
      adoptedPets: _adoptedPets,
      featuredPets: _featuredPets,
    ));
  }

  void _onAdoptPet(AdoptPet event, Emitter<PetState> emit) async {
    final pet = event.pet.copyWith(isAdopted: true);
    _adoptedPets.add(pet);
    _allPets = _updatePetStates(_allPets);
    await _saveAdopted();

    print('${pet.name} has been adopted!'); // Debug log

    emit(PetLoaded(
      pets: _allPets,
      favoritePets: _favoritePets,
      adoptedPets: _adoptedPets,
      featuredPets: _featuredPets,
    ));
  }

  void _onRefreshPets(RefreshPets event, Emitter<PetState> emit) async {
    try {
      print('Refreshing pets...'); // Debug log

      final pets = await petRepository.fetchPets();
      _allPets = _updatePetStates(pets);
      _featuredPets = _allPets.where((pet) => pet.isFeatured).toList();

      emit(PetLoaded(
        pets: _allPets,
        favoritePets: _favoritePets,
        adoptedPets: _adoptedPets,
        featuredPets: _featuredPets,
      ));
    } catch (e) {
      print('Error refreshing pets: $e'); // Debug log
      emit(PetError('Failed to refresh pets: $e'));
    }
  }

  // Helper method to update pet states with favorites and adopted status
  List<Pet> _updatePetStates(List<Pet> pets) {
    return pets.map((pet) {
      final isFavorite = _favoritePets.any((p) => p.id == pet.id);
      final isAdopted = _adoptedPets.any((p) => p.id == pet.id);
      return pet.copyWith(isFavorite: isFavorite, isAdopted: isAdopted);
    }).toList();
  }

  // Load persisted data from SharedPreferences
  void _loadPersistedData() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Load favorites
      final favoritesJson = prefs.getStringList('favorites') ?? [];
      _favoritePets = favoritesJson
          .map((json) => Pet.fromJson(jsonDecode(json)))
          .toList();

      // Load adopted pets
      final adoptedJson = prefs.getStringList('adopted') ?? [];
      _adoptedPets = adoptedJson
          .map((json) => Pet.fromJson(jsonDecode(json)))
          .toList();

      print('Loaded ${_favoritePets.length} favorites and ${_adoptedPets.length} adopted pets from storage');
    } catch (e) {
      print('Error loading persisted data: $e');
    }
  }

  // Save favorites to SharedPreferences
  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = _favoritePets
          .map((pet) => jsonEncode(pet.toJson()))
          .toList();
      await prefs.setStringList('favorites', favoritesJson);
      print('Saved ${_favoritePets.length} favorites to storage');
    } catch (e) {
      print('Error saving favorites: $e');
    }
  }

  // Save adopted pets to SharedPreferences
  Future<void> _saveAdopted() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final adoptedJson = _adoptedPets
          .map((pet) => jsonEncode(pet.toJson()))
          .toList();
      await prefs.setStringList('adopted', adoptedJson);
      print('Saved ${_adoptedPets.length} adopted pets to storage');
    } catch (e) {
      print('Error saving adopted pets: $e');
    }
  }

  @override
  Future<void> close() {
    petRepository.dispose();
    return super.close();
  }
}