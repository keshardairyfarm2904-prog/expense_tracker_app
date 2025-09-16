import 'package:expense_tracker_app/Expense.dart';
import 'package:expense_tracker_app/expenses_list.dart';
import 'package:expense_tracker_app/new_expenses.dart';
import 'package:expense_tracker_app/widgets/chart.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget{

  const Expenses({super.key,});
  @override
  State<StatefulWidget> createState() {
    return _ExpensesState();
  }

}

class _ExpensesState extends State<Expenses>{
  final List<Expense> _registeredExpenses = [
  
  ];

  void _openAddExpenseOverlay(){

    
      showModalBottomSheet(
        isScrollControlled: true,
        context: context, 
        builder: (ctx)=>  NewExpenses(onAddExpense:  _addExpense));
  }

  void _addExpense(Expense expense){
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void _removeExpense(Expense expense){
    final expenseIndex = _registeredExpenses.indexOf(expense);
    setState(() {
      _registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 3),
        content: Text("Expense Deleted"),
        action: SnackBarAction(label: "Undo", onPressed: (){
          setState(() {
            _registeredExpenses.insert(expenseIndex, expense);
          });
        }),
      )
      );
  }
  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center(
      child: Text("no expenses found. Start adding your expenses"),
    );

    if(_registeredExpenses.isNotEmpty){
      mainContent = ExpensesList(expenses:  _registeredExpenses, onRemoveExpense: _removeExpense,);
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        actions: [
          IconButton(onPressed: _openAddExpenseOverlay, icon: Icon(Icons.add)),
        ],
      ),
      body: Column(
        children: [
          Chart(expenses: _registeredExpenses),
          Expanded(child: mainContent)
        ],
      ),
    );
  }
  
}