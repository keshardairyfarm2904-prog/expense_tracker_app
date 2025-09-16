import 'package:expense_tracker_app/Expense.dart';
import 'package:expense_tracker_app/widgets/chart_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Chart extends StatelessWidget{
  const Chart({super.key, required this.expenses});

  final List<Expense> expenses;
  List<ExpenseBucket> get buckets {
      return [
        ExpenseBucket.forCategory(expenses, Category.food, Icons.food_bank),
        ExpenseBucket.forCategory(expenses, Category.travel, Icons.travel_explore),
        ExpenseBucket.forCategory(expenses, Category.leisure, Icons.energy_savings_leaf),
        // ExpenseBucket.forCategory(expenses, Category.travel, Icons.travel_explore),
        ExpenseBucket.forCategory(expenses, Category.work, Icons.work)
      ];
  }


  double get maxTotalExpense {
    double maxTotalExpense = 0;
    for(final bucket in buckets){
      if(bucket.totalExpenses > maxTotalExpense){
        maxTotalExpense= bucket.totalExpenses;
      }
    }
    // return maxTotalExpense;
      // Ensure we never return 0 to avoid division by zero
    return maxTotalExpense > 0 ? maxTotalExpense : 1;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 8
      ),
      width: double.infinity,
      height: 180,
        decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(  colors: [
            Color.fromARGB(255, 220, 189, 252),
            Color.fromARGB(255, 200, 169, 232),
          ], 
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
      
      ),
    ),
    child: Column(
      children: [
        Expanded(child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final bucket in buckets)
              ChartBar (
                fill: bucket.totalExpenses / maxTotalExpense,
              )
          ],
          
        )
        ),
        const SizedBox(height: 12,),
        Row(  
          children: buckets.map((bucket)=> Expanded(child: 
          Padding(padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(bucket.iconst as IconData?),),)).toList()
        )
      ],
    ),
    );
  
  }
  
}