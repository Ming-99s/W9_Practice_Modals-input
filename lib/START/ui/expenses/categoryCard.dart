import 'package:flutter/material.dart';
import '../../models/expense.dart';

class Categorycard extends StatelessWidget {
  final double amount;
  final Category category;

  const Categorycard({
    super.key,
    required this.amount,
    required this.category,
  });

  IconData get icon {
    switch (category) {
      case Category.food:
        return Icons.free_breakfast;
      case Category.travel:
        return Icons.travel_explore;
      case Category.leisure:
        return Icons.holiday_village;
      case Category.work:
        return Icons.work;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('\$ ${amount.toString()}'),
        Icon(icon), // Use your getter here
      ],
    );
  }
}
