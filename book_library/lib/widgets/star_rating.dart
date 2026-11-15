import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final int rating;
  final ValueChanged<int>? onChanged;
  final double size;
  final bool showEmpty;

  const StarRating({
    super.key,
    required this.rating,
    this.onChanged,
    this.size = 20,
    this.showEmpty = true,
  });

  @override
  Widget build(BuildContext context) {
    final count = showEmpty ? 5 : rating.clamp(0, 5);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final selected = index < rating;

        final icon = Icon(
          selected ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: size,
        );

        if (onChanged == null) {
          return icon;
        }

        return IconButton(
          onPressed: () => onChanged!(index + 1),
          icon: icon,
          padding: EdgeInsets.zero,
          constraints: BoxConstraints(minWidth: size + 8, minHeight: size + 8),
          visualDensity: VisualDensity.compact,
        );
      }),
    );
  }
}
