
import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../repositories/fake_recipe_repository.dart';
import '../widgets/recipe_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FakeRecipeRepository _repository = FakeRecipeRepository();

  late Future<List<Recipe>> _recipesFuture;

  String _selectedDifficulty = 'All';

  @override
  void initState() {
    super.initState();

    _recipesFuture = _repository.fetchRecipes();
  }

  void _retry() {
    setState(() {
      _recipesFuture = _repository.fetchRecipes();
    });
  }

  Future<void> _refresh() async {
    final future = _repository.fetchRecipes();

    setState(() {
      _recipesFuture = future;
    });

    try {
      await future;
    } catch (_) {
      // The FutureBuilder will display the error.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Բաղադրատոմսեր'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Recipe>>(
        future: _recipesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 200),
                Center(
                  child: CircularProgressIndicator(),
                ),
              ],
            );
          }

          if (snapshot.hasError) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 150),
                const Center(
                  child: Text(
                    'Սխալ առաջացավ։',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(height: 15),
                Center(
                  child: ElevatedButton(
                    onPressed: _retry,
                    child: const Text('Կրկին փորձել'),
                  ),
                ),
              ],
            );
          }

          final recipes = snapshot.data ?? [];

          if (recipes.isEmpty) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 200),
                Center(
                  child: Text(
                    'Բաղադրատոմսեր չկան',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            );
          }

          final filteredRecipes = _selectedDifficulty == 'All'
              ? recipes
              : recipes
                  .where(
                    (recipe) =>
                        recipe.difficulty == _selectedDifficulty,
                  )
                  .toList();

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Դժվարություն',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('Բոլորը'),
                      selected: _selectedDifficulty == 'All',
                      onSelected: (selected) {
                        setState(() {
                          _selectedDifficulty = 'All';
                        });
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Easy'),
                      selected: _selectedDifficulty == 'Easy',
                      onSelected: (selected) {
                        setState(() {
                          _selectedDifficulty = 'Easy';
                        });
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Medium'),
                      selected: _selectedDifficulty == 'Medium',
                      onSelected: (selected) {
                        setState(() {
                          _selectedDifficulty = 'Medium';
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                if (filteredRecipes.isEmpty)
                  const Center(
                    child: Text('Բաղադրատոմսեր չկան'),
                  )
                else
                  ...filteredRecipes.map(
                    (recipe) => RecipeTile(recipe: recipe),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
