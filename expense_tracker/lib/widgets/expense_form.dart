import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/category.dart';

class ExpenseForm extends StatefulWidget {
  final Function(String, int, Category) onAdd;

  const ExpenseForm({
    super.key,
    required this.onAdd,
  });

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  Category selectedCategory = Category.food;

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  void addExpense() {
    final title = titleController.text.trim();
    final amount = int.tryParse(amountController.text);

    if (title.isEmpty || amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Խնդրում ենք լրացնել դաշտերը ճիշտ։'),
        ),
      );
      return;
    }

    widget.onAdd(title, amount, selectedCategory);

    titleController.clear();
    amountController.clear();

    setState(() {
      selectedCategory = Category.food;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Անվանում',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: const InputDecoration(
              labelText: 'Գումար',
              suffixText: 'դր.',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: Category.values.map((category) {
              return ChoiceChip(
                label: Text('${category.emoji} ${category.title}'),
                selected: selectedCategory == category,
                onSelected: (selected) {
                  setState(() {
                    selectedCategory = category;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: addExpense,
              child: const Text('Ավելացնել'),
            ),
          ),
        ],
      ),
    );
  }
}
