import 'package:equatable/equatable.dart';
import '../models/pet.dart';

abstract class PetState extends Equatable {
  const PetState();

  @override
  List<Object> get props => [];
}

class PetInitial extends PetState {}

class PetLoading extends PetState {}

class PetLoaded extends PetState {
  final List<Pet> pets;
  final List<Pet> favoritePets;
  final List<Pet> adoptedPets;
  final List<Pet> featuredPets;

  const PetLoaded({
    required this.pets,
    required this.favoritePets,
    required this.adoptedPets,
    this.featuredPets = const [],
  });

  @override
  List<Object> get props => [pets, favoritePets, adoptedPets, featuredPets];
}

class PetError extends PetState {
  final String message;

  const PetError(this.message);

  @override
  List<Object> get props => [message];
}