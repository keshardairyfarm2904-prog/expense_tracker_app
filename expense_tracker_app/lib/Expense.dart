import 'package:flutter/material.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

final uuid = Uuid();

final dateFormatter  = DateFormat().add_yMd();

enum Category{
  food,
  travel,
  leisure,
  work
}



class Expense {

   Expense({required this.title, required this. amount, required this.date, required this.category}):
    id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category  category;

  String get formatDate{
    return dateFormatter.format(date);
  }
}


class ExpenseBucket{
  const ExpenseBucket({required this.category, required this.expenses, required this.iconst});

  ExpenseBucket.forCategory(List<Expense> allExpenses, this.category, this.iconst) :  expenses = allExpenses.where((expense)=>expense.category == category).toList();
  final Category category;
  final List<Expense> expenses;
  final IconData iconst;


  double get totalExpenses{
    double sum = 0;
    for (final expense in expenses){
        sum = sum + expense.amount;
    }
    return sum;
  }
}