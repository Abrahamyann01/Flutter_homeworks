
import 'dart:math';

import '../models/recipe.dart';

class FakeRecipeRepository {
  Future<List<Recipe>> fetchRecipes() async {
    await Future.delayed(const Duration(seconds: 2));

    if (Random().nextInt(3) == 0) {
      throw Exception('Something went wrong');
    }

    return const [
      Recipe(
        id: 1,
        name: 'Պիցցա',
        cuisine: 'Իտալական',
        cookTimeMinutes: 30,
        difficulty: 'Easy',
        rating: 4.8,
      ),
      Recipe(
        id: 2,
        name: 'Պաստա',
        cuisine: 'Իտալական',
        cookTimeMinutes: 20,
        difficulty: 'Easy',
        rating: 4.6,
      ),
      Recipe(
        id: 3,
        name: 'Սուշի',
        cuisine: 'Ճապոնական',
        cookTimeMinutes: 45,
        difficulty: 'Medium',
        rating: 4.9,
      ),
      Recipe(
        id: 4,
        name: 'Բորշչ',
        cuisine: 'Ուկրաինական',
        cookTimeMinutes: 60,
        difficulty: 'Medium',
        rating: 4.7,
      ),
      Recipe(
        id: 5,
        name: 'Օմլետ',
        cuisine: 'Ֆրանսիական',
        cookTimeMinutes: 10,
        difficulty: 'Easy',
        rating: 4.5,
      ),
      Recipe(
        id: 6,
        name: 'Լազանյա',
        cuisine: 'Իտալական',
        cookTimeMinutes: 50,
        difficulty: 'Hard',
        rating: 4.9,
      ),
    ];
  }
}
