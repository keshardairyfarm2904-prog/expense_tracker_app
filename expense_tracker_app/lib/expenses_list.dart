import 'package:expense_tracker_app/Expense.dart';
import 'package:expense_tracker_app/ExpenseItem.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget{

    const ExpensesList({super.key, required this.expenses, required this.onRemoveExpense});
  final List<Expense> expenses;
  final void Function(Expense expense) onRemoveExpense;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ListView.builder(
      itemCount: expenses.length, 
      itemBuilder: (ctx, index)=>Dismissible(
        onDismissed: (direction){onRemoveExpense(expenses[index]);} ,
        key: ValueKey(expenses[index]), 
        child: Expenseitem(expenses[index])) );
  }
  
}