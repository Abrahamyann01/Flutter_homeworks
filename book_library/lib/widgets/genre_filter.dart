import 'package:flutter/material.dart';

import '../models/book.dart';

class GenreFilter extends StatelessWidget {
  final Genre? selectedGenre;
  final ValueChanged<Genre?> onChanged;

  const GenreFilter({
    super.key,
    required this.selectedGenre,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          const SizedBox(width: 10),

          ChoiceChip(
            label: const Text('Բոլորը'),
            selected: selectedGenre == null,
            onSelected: (_) {
              onChanged(null);
            },
          ),

          const SizedBox(width: 10),

          ...Genre.values.map((genre) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(genre.label),
                selected: selectedGenre == genre,
                onSelected: (_) {
                  onChanged(genre);
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
