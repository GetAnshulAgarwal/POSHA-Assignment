/*import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:petadoptionapp/bloc/pet_bloc.dart';
import 'package:petadoptionapp/bloc/pet_event.dart';
import 'package:petadoptionapp/bloc/pet_state.dart';
import 'package:petadoptionapp/models/pet.dart';
import 'package:petadoptionapp/repository/pet_repository.dart';

@GenerateMocks([PetRepository])
import 'pet_bloc_test.mocks.dart';

void main() {
  group('PetBloc', () {
    late MockPetRepository mockPetRepository;
    late PetBloc petBloc;

    setUp(() {
      mockPetRepository = MockPetRepository();
      petBloc = PetBloc(petRepository: mockPetRepository);
    });

    tearDown(() {
      petBloc.close();
    });

    test('initial state is PetInitial', () {
      expect(petBloc.state, PetInitial());
    });

    group('LoadPets', () {
      final testPets = [
        const Pet(
          id: 1,
          name: 'Test Pet',
          age: 2,
          price: 100.0,
          image: 'test_image.jpg',
          breed: 'Test Breed',
          description: 'Test Description',
          location: 'Test Location',
        ),
      ];

      blocTest<PetBloc, PetState>(
        'emits [PetLoading, PetLoaded] when LoadPets succeeds',
        build: () {
          when(mockPetRepository.fetchPets())
              .thenAnswer((_) async => testPets);
          return petBloc;
        },
        act: (bloc) => bloc.add(LoadPets()),
        expect: () => [
          PetLoading(),
          PetLoaded(pets: testPets, favoritePets: [], adoptedPets: []),
        ],
      );

      blocTest<PetBloc, PetState>(
        'emits [PetLoading, PetError] when LoadPets fails',
        build: () {
          when(mockPetRepository.fetchPets())
              .thenThrow(Exception('Failed to fetch pets'));
          return petBloc;
        },
        act: (bloc) => bloc.add(LoadPets()),
        expect: () => [
          PetLoading(),
          const PetError('Exception: Failed to fetch pets'),
        ],
      );
    });

    group('ToggleFavorite', () {
      const testPet = Pet(
        id: 1,
        name: 'Test Pet',
        age: 2,
        price: 100.0,
        image: 'test_image.jpg',
        breed: 'Test Breed',
        description: 'Test Description',
        location: 'Test Location',
      );

      blocTest<PetBloc, PetState>(
        'adds pet to favorites when not already favorited',
        build: () => petBloc,
        seed: () => const PetLoaded(pets: [testPet], favoritePets: [], adoptedPets: []),
        act: (bloc) => bloc.add(const ToggleFavorite(testPet)),
        expect: () => [
          PetLoaded(
            pets: [testPet.copyWith(isFavorite: true)],
            favoritePets: [testPet.copyWith(isFavorite: true)],
            adoptedPets: const [],
          ),
        ],
      );
    });

    group('AdoptPet', () {
      const testPet = Pet(
        id: 1,
        name: 'Test Pet',
        age: 2,
        price: 100.0,
        image: 'test_image.jpg',
        breed: 'Test Breed',
        description: 'Test Description',
        location: 'Test Location',
      );

      blocTest<PetBloc, PetState>(
        'adds pet to adopted list when adopted',
        build: () => petBloc,
        seed: () => const PetLoaded(pets: [testPet], favoritePets: [], adoptedPets: []),
        act: (bloc) => bloc.add(const AdoptPet(testPet)),
        expect: () => [
          PetLoaded(
            pets: [testPet.copyWith(isAdopted: true)],
            favoritePets: const [],
            adoptedPets: [testPet.copyWith(isAdopted: true)],
          ),
        ],
      );
    });
  });
}*/