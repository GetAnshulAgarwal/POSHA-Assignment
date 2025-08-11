import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petadoptionapp/screens/petdetail_screen.dart';
import '../bloc/pet_bloc.dart';
import '../bloc/pet_state.dart';
import '../bloc/pet_event.dart';
import '../widgets/pet_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Pets'),
        centerTitle: true,
      ),
      body: BlocBuilder<PetBloc, PetState>(
        builder: (context, state) {
          if (state is PetLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PetLoaded) {
            if (state.favoritePets.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 80,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'No favorite pets yet',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Start adding pets to your favorites\nby tapping the heart icon',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.5),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            return
             GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8, // Increased from 0.75
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemCount: state.favoritePets.length,
                itemBuilder: (context, index) {
                  final pet = state.favoritePets[index];
                  return PetCard(
                    pet: pet,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PetDetailScreen(pet: pet),
                      ),
                    ),
                    onFavorite: () => context.read<PetBloc>().add(ToggleFavorite(pet)),
                  );
                },
              );
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
    );
  }
}