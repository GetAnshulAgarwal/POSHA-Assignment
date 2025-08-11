import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petadoptionapp/main.dart';
import 'package:petadoptionapp/bloc/pet_bloc.dart';
import 'package:petadoptionapp/repository/pet_repository.dart';
import 'package:petadoptionapp/widgets/pet_card.dart';
import 'package:petadoptionapp/models/pet.dart';

void main() {
  group('Widget Tests', () {
    testWidgets('PetCard displays pet information correctly', (tester) async {
      const testPet = Pet(
        id: 1,
        name: 'Test Pet',
        age: 2,
        price: 100.0,
        image: 'https://via.placeholder.com/150',
        breed: 'Test Breed',
        description: 'Test Description',
        location: 'Test Location',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PetCard(
              pet: testPet,
              onTap: () {},
              onFavorite: () {},
            ),
          ),
        ),
      );

      expect(find.text('Test Pet'), findsOneWidget);
      expect(find.text('Test Breed'), findsOneWidget);
      expect(find.text('2 years old'), findsOneWidget);
      expect(find.text('\$100'), findsOneWidget);
    });

    testWidgets('App starts with correct navigation', (tester) async {
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => PetBloc(petRepository: PetRepository()),
          child: const MaterialApp(home: MyApp()),
        ),
      );

      await tester.pump();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Favorites'), findsOneWidget);
      expect(find.text('History'), findsOneWidget);
    });
  });
}