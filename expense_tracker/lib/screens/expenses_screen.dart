import 'package:flutter/material.dart';

import '../data/expenses_data.dart';
import '../models/category.dart';
import '../models/expense.dart';
import '../widgets/expense_form.dart';
import '../widgets/expense_tile.dart';
import '../widgets/category_filter.dart';
import 'edit_expense_screen.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> expenses = List.from(initialExpenses);

  Category? selectedCategory;

  List<Expense> get filteredExpenses {
    if (selectedCategory == null) {
      return expenses;
    }

    return expenses.where((expense) {
      return expense.category == selectedCategory;
    }).toList();
  }

  int get totalAmount {
    return filteredExpenses.fold(
      0,
      (sum, expense) => sum + expense.amount,
    );
  }

  void addExpense(String title, int amount, Category category) {
    final expense = Expense(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      amount: amount,
      category: category,
    );

    setState(() {
      expenses.add(expense);
    });
  }

  void deleteExpense(Expense expense) {
    final index = expenses.indexWhere(
      (item) => item.id == expense.id,
    );

    if (index == -1) return;

    setState(() {
      expenses.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${expense.title} ջնջվեց։'),
        action: SnackBarAction(
          label: 'Վերադարձնել',
          onPressed: () {
            setState(() {
              final insertIndex =
                  index < expenses.length ? index : expenses.length;
              expenses.insert(insertIndex, expense);
            });
          },
        ),
      ),
    );
  }

  Future<void> editExpense(Expense expense) async {
    final newAmount = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return EditExpenseScreen(expense: expense);
        },
      ),
    );

    if (newAmount == null || !mounted) return;

    setState(() {
      final index = expenses.indexWhere(
        (item) => item.id == expense.id,
      );

      if (index != -1) {
        expenses[index] = expense.copyWith(amount: newAmount);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleExpenses = filteredExpenses;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Իմ ծախսերը'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(35),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              'Ընդամենը՝ $totalAmount դր.',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          ExpenseForm(onAdd: addExpense),
          const Divider(),
          CategoryFilter(
            selectedCategory: selectedCategory,
            onSelected: (category) {
              setState(() {
                selectedCategory = category;
              });
            },
          ),
          const SizedBox(height: 10),
          Expanded(
            child: visibleExpenses.isEmpty
                ? const Center(
                    child: Text(
                      'Ծախսեր չկան։',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.separated(
                    itemCount: visibleExpenses.length,
                    separatorBuilder: (context, index) {
                      return const Divider(height: 1);
                    },
                    itemBuilder: (context, index) {
                      final expense = visibleExpenses[index];

                      return Dismissible(
                        key: ValueKey(expense.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(
                            Icons.delete,
                            color: Colors.white,
                          ),
                        ),
                        onDismissed: (_) {
                          deleteExpense(expense);
                        },
                        child: ExpenseTile(
                          expense: expense,
                          onTap: () => editExpense(expense),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
