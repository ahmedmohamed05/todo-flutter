import 'package:flutter/material.dart';
import 'package:project/app_engine.dart';
import 'package:project/colors.dart';
import 'package:project/components/categories_bar.dart';
import 'package:project/components/category_and_tasks.dart';
import 'package:project/components/task_filter_bar.dart';
import 'package:project/components/hero_text.dart';
import 'package:project/pages/new_task.dart';
import 'package:project/todos_progress_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<CategoryModel> categories = [];
  final List<CategoryModel> displayCategories = [];
  int selectedCategoryIndex = 0;
  double allTasksProgress = 0;
  int tasksCount = 0;
  int completedTasksCount = 0;

  @override
  void initState() {
    super.initState();
    categories.add(CategoryModel(title: 'fitness'));
    categories[0].createTask('Workout');
    categories[0].createTask('Run');
    categories[0].createTask('Cardio');
    categories[0].createTask('Eat');
    categories[0].createTask('night meal');
    categories[0].toggleTaskCompletion(0);
    categories[0].toggleTaskCompletion(1);
    categories[0].toggleTaskCompletion(4);

    categories.add(CategoryModel(title: 'shop'));
    categories[1].createTask('Buy Oil');
    categories[1].createTask(
      'Buy clothes, this is a longer task that wraps cleanly in the list',
    );
    categories[1].toggleTaskCompletion(0);
    categories[1].toggleTaskCompletion(1);

    _buildDisplayCategories();
    _refreshStats();
  }

  void _buildDisplayCategories() {
    displayCategories
      ..clear()
      ..add(CategoryModel(title: 'All'));

    for (final category in categories) {
      displayCategories.add(category);
    }

    _syncAllCategory();
  }

  void _syncAllCategory() {
    if (displayCategories.isEmpty) return;

    final allCategory = displayCategories.first;
    allCategory.clearTasks();

    for (final category in categories) {
      for (final task in category.tasks) {
        allCategory.addTask(task);
      }
    }
  }

  void _refreshStats() {
    setState(() {
      tasksCount = 0;
      completedTasksCount = 0;
      allTasksProgress = 0;

      for (final category in categories) {
        tasksCount += category.tasks.length;
        completedTasksCount += category.completedTasksCount;
        allTasksProgress += category.progress;
      }

      if (categories.isNotEmpty) {
        allTasksProgress = allTasksProgress / categories.length;
      }
    });
  }

  void _handleCategorySelection(int index) {
    setState(() => selectedCategoryIndex = index);
  }

  Future<void> _showAddCategoryDialog() async {
    final controller = TextEditingController();
    final categoryName = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('New category'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Category name'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final trimmed = controller.text.trim();
                if (trimmed.isNotEmpty) {
                  Navigator.pop(dialogContext, trimmed);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (categoryName == null || categoryName.trim().isEmpty) return;

    final trimmedName = categoryName.trim();
    final alreadyExists = categories.any(
      (category) => category.title.toLowerCase() == trimmedName.toLowerCase(),
    );

    if (alreadyExists) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This category already exists.')),
      );
      return;
    }

    setState(() {
      categories.add(CategoryModel(title: trimmedName));
      _buildDisplayCategories();
      selectedCategoryIndex = displayCategories.length - 1;
    });
    _syncAllCategory();
    _refreshStats();
  }

  void _handleTaskToggle(int taskIndex) {
    final selectedCategory = displayCategories[selectedCategoryIndex];
    if (selectedCategory.title == 'All') {
      selectedCategory.tasks[taskIndex].toggleCompleted();
    } else {
      categories[selectedCategoryIndex - 1].toggleTaskCompletion(taskIndex);
    }
    _syncAllCategory();
    _refreshStats();
  }

  void _handleTaskDelete(int taskIndex) {
    final selectedCategory = displayCategories[selectedCategoryIndex];
    if (selectedCategory.title == 'All') {
      final task = selectedCategory.tasks[taskIndex];
      task.sourceCategory?.deleteTaskByReference(task);
      _syncAllCategory();
    } else {
      categories[selectedCategoryIndex - 1].deleteTask(taskIndex);
      _syncAllCategory();
    }
    _refreshStats();
  }

  Future<void> _openNewTaskPage() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NewTaskPage(
          categories: categories,
          initialCategoryIndex: selectedCategoryIndex == 0
              ? 0
              : selectedCategoryIndex - 1,
          onTaskCreated: (title, categoryIndex, dueDate) {
            setState(() {
              categories[categoryIndex].createTask(title, dueDate: dueDate);
            });
            _syncAllCategory();
            _refreshStats();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedCategory = displayCategories[selectedCategoryIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'All Tasks',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        elevation: 1,
        shadowColor: Colors.grey,
        backgroundColor: Colors.white,
        leading: Container(
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.checklist,
            size: 24,
            color: AppColors.primary,
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(
          left: 10,
          top: 20,
          right: 10,
          bottom: 20,
        ),
        color: AppColors.neutral_2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeroText('Your Daily Focus'),
            TodosProgressBar(
              allTasksNumber: tasksCount,
              completed: completedTasksCount,
              progressPercentage: allTasksProgress,
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: allTasksProgress / 100,
              minHeight: 10,
              backgroundColor: AppColors.neutral_3,
              color: AppColors.primary,
            ),
            const SizedBox(height: 10),
            const TodoFilterBar(),
            const Divider(),
            CategoriesBar(
              categories: displayCategories,
              selectedIndex: selectedCategoryIndex,
              onCategorySelected: _handleCategorySelection,
              onAddCategory: _showAddCategoryDialog,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  CategoryAndTasks(
                    category: selectedCategory,
                    onToggleTask: _handleTaskToggle,
                    onDeleteTask: _handleTaskDelete,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openNewTaskPage,
        backgroundColor: AppColors.primary,
        tooltip: 'Create new task',
        child: const Icon(Icons.add, color: AppColors.neutral, size: 30),
      ),
      bottomSheet: const Padding(padding: EdgeInsets.only(bottom: 80)),
    );
  }
}
