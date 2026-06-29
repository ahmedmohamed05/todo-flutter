import 'package:flutter/material.dart';
import 'package:project/app_engine.dart';
import 'package:project/colors.dart';

class CategoryAndTasks extends StatelessWidget {
  const CategoryAndTasks({
    super.key,
    required this.category,
    required this.onToggleTask,
    required this.onDeleteTask,
  });

  final CategoryModel category;
  final ValueChanged<int> onToggleTask;
  final ValueChanged<int> onDeleteTask;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CategoryHeader(
          categoryTitle: category.title,
          numberOfTasks: category.tasks.length,
          progress: category.progress,
        ),
        const SizedBox(height: 15),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: category.tasks.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final task = category.tasks[index];
            return Task(
              task: task,
              onToggle: () => onToggleTask(index),
              onDelete: () => onDeleteTask(index),
            );
          },
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}

class CategoryHeader extends StatelessWidget {
  const CategoryHeader({
    super.key,
    required this.categoryTitle,
    required this.numberOfTasks,
    required this.progress,
  });

  final String categoryTitle;
  final double progress;
  final int numberOfTasks;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showCompactProgress = constraints.maxWidth < 520;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 10, height: 30, color: AppColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    categoryTitle,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary_2,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    '$numberOfTasks tasks',
                    style: const TextStyle(fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (showCompactProgress)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('PROGRESS', style: TextStyle(fontSize: 14)),
                      Text(
                        '$progress%',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: progress / 100,
                    minHeight: 8,
                    backgroundColor: AppColors.neutral_3,
                    color: AppColors.primary,
                  ),
                ],
              )
            else
              Row(
                children: [
                  const Text('PROGRESS', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: progress / 100,
                      minHeight: 8,
                      backgroundColor: AppColors.neutral_3,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$progress%',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class Task extends StatelessWidget {
  const Task({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.neutral,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Checkbox(
          value: task.completed,
          onChanged: (_) => onToggle(),
          activeColor: AppColors.primary,
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 18,
            decoration: task.completed ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: task.dueDateLabel != 'No Due Date'
            ? Text(
                task.dueDateLabel,
                style: const TextStyle(color: AppColors.secondary_3),
              )
            : null,
        trailing: IconButton(
          onPressed: onDelete,
          icon: const Icon(Icons.delete_outline_rounded),
          color: AppColors.secondary_3,
        ),
      ),
    );
  }
}
