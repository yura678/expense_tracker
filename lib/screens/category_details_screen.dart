import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../models/category.dart';

class CategoryDetailsScreen extends StatelessWidget {
  final ExpenseCategory category;
  final List<Expense> expenses;

  const CategoryDetailsScreen({
    super.key,
    required this.category,
    required this.expenses,
  });

  List<Expense> get _categoryExpenses =>
      expenses.where((e) => e.category == category).toList();

  double get _total =>
      _categoryExpenses.fold(0.0, (sum, e) => sum + e.amount);

  @override
  Widget build(BuildContext context) {
    final categoryExpenses = _categoryExpenses;

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        backgroundColor: category.color,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            color: category.color.withValues(alpha: 0.1),
            child: Column(
              children: [
                Icon(category.icon, size: 48, color: category.color),
                const SizedBox(height: 8),
                Text(
                  'Total: \$${_total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${categoryExpenses.length} transaction${categoryExpenses.length == 1 ? '' : 's'}',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          Expanded(
            child: categoryExpenses.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox, size: 80, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text(
                          'No expenses yet',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: categoryExpenses.length,
                    itemBuilder: (context, index) {
                      final expense = categoryExpenses[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor:
                                category.color.withValues(alpha: 0.15),
                            child: Icon(category.icon,
                                color: category.color, size: 20),
                          ),
                          title: Text(expense.title),
                          subtitle: Text(expense.formattedDate),
                          trailing: Text(
                            expense.formattedAmount,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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