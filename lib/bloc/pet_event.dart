import 'package:equatable/equatable.dart';
import '../models/pet.dart';

abstract class PetEvent extends Equatable {
  const PetEvent();

  @override
  List<Object> get props => [];
}

class LoadPets extends PetEvent {}

class SearchPets extends PetEvent {
  final String query;

  const SearchPets(this.query);

  @override
  List<Object> get props => [query];
}

class ToggleFavorite extends PetEvent {
  final Pet pet;

  const ToggleFavorite(this.pet);

  @override
  List<Object> get props => [pet];
}

class AdoptPet extends PetEvent {
  final Pet pet;

  const AdoptPet(this.pet);

  @override
  List<Object> get props => [pet];
}

class RefreshPets extends PetEvent {}