import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/expense.dart';

class ExpenseForm extends StatefulWidget {
  final void Function(Expense expense) callback;

  const ExpenseForm({super.key, required this.callback});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  Category selectedCategory = Category.work;
  

  void cancel() {
    Navigator.pop(context);
  }

  void submit() {
    final title = _titleController.text.trim();
    final amountText = _amountController.text.trim();

    if (title.isEmpty || amountText.isEmpty) {
      _showAlert("Please fill in all fields.");
      return;
    }

    final amount = double.tryParse(amountText);

    if (amount == null) {
      _showAlert("Amount must be a valid number.");
      return;
    }

    widget.callback(
      Expense(
        title: title,
        amount: amount,
        category: selectedCategory
      ),
    );

    Navigator.pop(context);
  }

  void _showAlert(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Invalid Input"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              label: Text("Title"),
            ),
            maxLength: 50,
          ),

          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            decoration: InputDecoration(
              label: Text("Amount"),
              prefixText: '\$ ',
            ),
            maxLength: 10,
          ),

          DropdownButton(
            value: selectedCategory,
            items: Category.values.map((c){
              return DropdownMenuItem(
                value: c,
                child: Text(c.name));
            }).toList(), 
            onChanged: (value){
              setState(() {
                selectedCategory = value!;
              });
            }
          ),
          

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: cancel,
                child: Text("Cancel"),
              ),
              SizedBox(width: 15),
              ElevatedButton(
                onPressed: submit,
                child: Text("Create"),
              ),
            ],
          )
        ],
      ),
    );
  }
}
