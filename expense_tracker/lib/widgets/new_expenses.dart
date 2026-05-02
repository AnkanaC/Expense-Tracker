import 'package:flutter/material.dart';

class NewExpenses extends StatefulWidget {
  const NewExpenses({super.key});

  @override
  State<NewExpenses> createState() => _NewExpensesState();
}

class _NewExpensesState extends State<NewExpenses> {

  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: const InputDecoration(
              label: Text('Title'),
            ),
            keyboardType: TextInputType.text,
          ),
          
          const SizedBox(height: 16),

          TextField(
            controller: _amountController,
            maxLength: 10,
            decoration: const InputDecoration(
              prefixText: '\$ ',
              label: Text('Amount'),
            ),
            keyboardType: TextInputType.number,
          ),

          Row(
            children: [
              ElevatedButton(
                onPressed: (){}, 
                child: const Text('Add Expense'),
              ),

              const SizedBox(width: 16),

              ElevatedButton(
                onPressed: (){}, 
                child: const Text('Cancel Expense'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}