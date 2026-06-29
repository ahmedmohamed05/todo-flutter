import 'package:flutter/material.dart';
import 'package:project/colors.dart';

enum TodoFilter { today, tomorrow, upcoming }

class TodoFilterBar extends StatefulWidget {
  const TodoFilterBar({super.key});

  @override
  State<TodoFilterBar> createState() => _TodoFilterBarState();
}

class _TodoFilterBarState extends State<TodoFilterBar> {
  TodoFilter selectedFilter = TodoFilter.today;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 15,
      children: [
        filterButton("Today", TodoFilter.today),
        filterButton("Tomorrow", TodoFilter.tomorrow),
        filterButton("Upcoming", TodoFilter.upcoming),
      ],
    );
  }

  void handleFilterChange(TodoFilter newFilter) {
    setState(() {
      if (selectedFilter == newFilter) return;
      selectedFilter = newFilter;
    });
  }

  Widget filterButton(String text, TodoFilter filter) {
    final selected = selectedFilter == filter;

    ButtonStyle btnStyle = FilledButton.styleFrom(
      backgroundColor: selected ? AppColors.primary : AppColors.neutral,
      foregroundColor: selected ? AppColors.neutral : AppColors.secondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      side: BorderSide(
        color: selected ? AppColors.neutral : AppColors.neutral_2,
      ),
    );

    return Expanded(
      child: FilledButton(
        onPressed: () => handleFilterChange(filter),
        style: btnStyle,
        child: Text(
          text,
          style: TextStyle(
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
