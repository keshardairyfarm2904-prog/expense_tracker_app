import 'package:flutter/material.dart';

class ChartBar extends StatelessWidget{

  ChartBar({super.key, required  this.fill});
   final double fill;
  @override
  Widget build(BuildContext context) {
     // Ensure fill is between 0.0 and 1.0
    final safeFill = fill.isNaN || fill.isInfinite || fill < 0.0 
        ? 0.0 
        : (fill > 1.0 ? 1.0 : fill);

   return Expanded(child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: FractionallySizedBox(
      heightFactor: safeFill,
      child: DecoratedBox(decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        color: Color.fromARGB(255, 117, 28, 206),
      )),
    ),
    )
  );
  }
  
}