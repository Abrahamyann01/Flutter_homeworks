import 'package:flutter/material.dart';

import '../models/expense.dart';

class ExpenseTile extends StatelessWidget {
  final Expense expense;
  final VoidCallback onTap;

  const ExpenseTile({
    super.key,
    required this.expense,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Text(
        expense.category.emoji,
        style: const TextStyle(fontSize: 25),
      ),
      title: Text(expense.title),
      subtitle: Text(expense.category.title),
      trailing: Text('${expense.amount} դր.'),
    );
  }
}
