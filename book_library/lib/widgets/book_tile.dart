import 'package:flutter/material.dart';

import '../models/book.dart';
import 'star_rating.dart';

class BookTile extends StatelessWidget {
  final Book book;
  final ValueChanged<bool?> onReadChanged;
  final VoidCallback onTap;

  const BookTile({
    super.key,
    required this.book,
    required this.onReadChanged,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        onTap: onTap,

        leading: Checkbox(value: book.isRead, onChanged: onReadChanged),

        title: Text(
          book.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            decoration: book.isRead
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),

        subtitle: Text('${book.author} • ${book.genre.label}'),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (book.rating > 0) ...[
              StarRating(rating: book.rating, size: 17, showEmpty: false),
              const SizedBox(width: 5),
            ],

            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
