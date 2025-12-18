import 'package:flutter/material.dart';
import '../../models/expense.dart';
import 'package:intl/intl.dart';

class ExpensesView extends StatefulWidget {
  final List<Expense> expenses ;
  const ExpensesView({super.key ,required this.expenses});

  @override
  State<ExpensesView> createState() => _ExpensesViewState();
}

class _ExpensesViewState extends State<ExpensesView> {
  @override
  Widget build(BuildContext context) {

     Widget body = Center(child: Text('No Expenses found.Start adding some!'),);

    if(widget.expenses.isNotEmpty){
      body = ListView.builder(
      itemCount: widget.expenses.length,
      itemBuilder: (context, index) {
      final expanse = widget.expenses[index];
      return Dismissible(
        key: ValueKey(expanse.id), 
        direction:DismissDirection.endToStart ,
        onDismissed: (direction){
        final deletedExpense = widget.expenses[index];

        setState(() {
          widget.expenses.removeAt(index);
        });
        ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Expense deleted'),
                action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () {
                    setState(() {
                      widget.expenses.insert(index, deletedExpense);
                    });
                  },
                ),
                duration: const Duration(seconds: 3),
              ),
            );
        },
        child: ExpenseItem(expense: widget.expenses[index])

      );
      }
    );

    }
    return body;
  }
}

class ExpenseItem extends StatelessWidget {
  final Expense expense;
  const ExpenseItem({super.key, required this.expense});
  

  IconData get expenseIcon {
    switch (expense.category) {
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

String get expenseDate {
  return DateFormat.yMMMd().format(expense.date);
}

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.title,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("${expense.amount.toStringAsFixed(2)} \$"),
                ],
              ),
              Spacer(),
              Row(children: [Padding(
                padding: const EdgeInsets.all(10.0),
                child: Icon(expenseIcon),
              ), 
              
              Text(expenseDate)
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
