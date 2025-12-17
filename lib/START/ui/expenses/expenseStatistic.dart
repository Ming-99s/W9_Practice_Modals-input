import 'package:flutter/material.dart';
import 'categoryCard.dart';
import '../../models/expense.dart';

class Expensestatistic extends StatelessWidget {
  final List<Expense> expanse;

  const Expensestatistic({
    super.key,
    required this.expanse,
  });

  double totalForCategory(Category category) {
    double total = 0;

    for (var e in expanse) {
      if (e.category == category) {
        total += e.amount;
      }
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(25),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 25 ,vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var category in Category.values)
              Categorycard(
                amount: totalForCategory(category),
                category: category,
              ),
          ],
        ),
      ),
    );
  }
}
