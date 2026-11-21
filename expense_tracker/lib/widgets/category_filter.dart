import 'package:flutter/material.dart';

import '../models/category.dart';

class CategoryFilter extends StatelessWidget {
  final Category? selectedCategory;
  final Function(Category?) onSelected;

  const CategoryFilter({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ChoiceChip(
            label: const Text('Բոլորը'),
            selected: selectedCategory == null,
            onSelected: (_) => onSelected(null),
          ),
          ...Category.values.map((category) {
            return Padding(
              padding: const EdgeInsets.only(left: 6),
              child: ChoiceChip(
                label: Text('${category.emoji} ${category.title}'),
                selected: selectedCategory == category,
                onSelected: (_) => onSelected(category),
              ),
            );
          }),
        ],
      ),
    );
  }
}
