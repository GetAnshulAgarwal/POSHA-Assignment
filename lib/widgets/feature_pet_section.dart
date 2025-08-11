import 'package:flutter/material.dart';
import '../models/pet.dart';
import 'pet_card.dart';

class FeaturedPetsSection extends StatelessWidget {
  final List<Pet> featuredPets;
  final Function(Pet) onPetTap;
  final Function(Pet) onFavorite;

  const FeaturedPetsSection({
    super.key,
    required this.featuredPets,
    required this.onPetTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: featuredPets.length,
        itemBuilder: (context, index) {
          final pet = featuredPets[index];
          return Container(
            width: 200,
            margin: const EdgeInsets.only(right: 16),
            child: PetCard(
              pet: pet,
              onTap: () => onPetTap(pet),
              onFavorite: () => onFavorite(pet),
            ),
          );
        },
      ),
    );
  }
}