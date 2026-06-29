import 'package:flutter/material.dart';
import './colors.dart';

class TodosProgressBar extends StatelessWidget {
  final double progressPercentage;
  final int completed, allTasksNumber;
  const TodosProgressBar({
    super.key,
    required this.progressPercentage,
    required this.completed,
    required this.allTasksNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            "You've completed $completed of $allTasksNumber tasks today",
            style: const TextStyle(fontSize: 14),
            softWrap: true,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '${progressPercentage.toStringAsFixed(0)}%',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
