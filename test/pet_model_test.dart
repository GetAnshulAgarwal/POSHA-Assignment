import 'package:flutter_test/flutter_test.dart';
import 'package:petadoptionapp/models/pet.dart';

void main() {
  group('Pet Model', () {
    test('should create Pet from JSON correctly', () {
      final json = {
        'id': 1,
        'name': 'Test Pet',
        'age': 2,
        'price': 100.0,
        'image': 'test_image.jpg',
        'breed': 'Test Breed',
        'description': 'Test Description',
        'location': 'Test Location',
      };

      final pet = Pet.fromJson(json);

      expect(pet.id, 1);
      expect(pet.name, 'Test Pet');
      expect(pet.age, 2);
      expect(pet.price, 100.0);
      expect(pet.image, 'test_image.jpg');
      expect(pet.breed, 'Test Breed');
      expect(pet.description, 'Test Description');
      expect(pet.location, 'Test Location');
      expect(pet.isAdopted, false);
      expect(pet.isFavorite, false);
    });

    test('should convert Pet to JSON correctly', () {
      const pet = Pet(
        id: 1,
        name: 'Test Pet',
        age: 2,
        price: 100.0,
        image: 'test_image.jpg',
        breed: 'Test Breed',
        description: 'Test Description',
        location: 'Test Location',
      );

      final json = pet.toJson();

      expect(json['id'], 1);
      expect(json['name'], 'Test Pet');
      expect(json['age'], 2);
      expect(json['price'], 100.0);
      expect(json['image'], 'test_image.jpg');
      expect(json['breed'], 'Test Breed');
      expect(json['description'], 'Test Description');
      expect(json['location'], 'Test Location');
    });

    test('should create copy with modified properties', () {
      const pet = Pet(
        id: 1,
        name: 'Test Pet',
        age: 2,
        price: 100.0,
        image: 'test_image.jpg',
        breed: 'Test Breed',
        description: 'Test Description',
        location: 'Test Location',
      );

      final modifiedPet = pet.copyWith(
        name: 'Modified Pet',
        isAdopted: true,
        isFavorite: true,
      );

      expect(modifiedPet.id, 1);
      expect(modifiedPet.name, 'Modified Pet');
      expect(modifiedPet.age, 2);
      expect(modifiedPet.isAdopted, true);
      expect(modifiedPet.isFavorite, true);
      expect(modifiedPet.breed, 'Test Breed');
    });

    test('should support equality comparison', () {
      const pet1 = Pet(
        id: 1,
        name: 'Test Pet',
        age: 2,
        price: 100.0,
        image: 'test_image.jpg',
        breed: 'Test Breed',
        description: 'Test Description',
        location: 'Test Location',
      );

      const pet2 = Pet(
        id: 1,
        name: 'Test Pet',
        age: 2,
        price: 100.0,
        image: 'test_image.jpg',
        breed: 'Test Breed',
        description: 'Test Description',
        location: 'Test Location',
      );

      expect(pet1, equals(pet2));
    });
  });
}