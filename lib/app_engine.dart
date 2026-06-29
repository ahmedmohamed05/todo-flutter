import 'dart:collection';

class TaskModel {
  TaskModel({
    required this.title,
    required this.category,
    this.completed = false,
    this.dueDate,
  });

  final DateTime dateCreated = DateTime.now();
  String title;
  bool completed;
  String category;
  final DateTime? dueDate;
  CategoryModel? sourceCategory;

  void toggleCompleted() {
    completed = !completed;
  }

  void changeCategory(String newCategory) {
    final trimmed = newCategory.trim();
    if (trimmed.isEmpty || trimmed == category) return;
    category = trimmed;
  }

  String get dueDateLabel {
    if (dueDate == null) {
      return 'No Due Date';
    }

    final month = dueDate!.month.toString().padLeft(2, '0');
    final day = dueDate!.day.toString().padLeft(2, '0');
    return '$month/$day/${dueDate!.year}';
  }
}

class CategoryModel {
  CategoryModel({required this.title});

  String title;
  final List<TaskModel> _tasks = [];
  double _progress = 0;

  void changeCategoryTitle(String newTitle) {
    final trimmedTitle = newTitle.trim();
    if (trimmedTitle.isEmpty || trimmedTitle == title) return;

    title = trimmedTitle;
    for (final task in _tasks) {
      task.changeCategory(trimmedTitle);
    }
  }

  UnmodifiableListView<TaskModel> get tasks => UnmodifiableListView(_tasks);

  void _updateProgress() {
    if (_tasks.isEmpty) {
      _progress = 0;
      return;
    }

    final completedCount = _tasks.where((task) => task.completed).length;
    _progress = double.parse(
      ((completedCount / _tasks.length) * 100).toStringAsFixed(2),
    );
  }

  double get progress => _progress;

  void createTask(String title, {DateTime? dueDate}) {
    if (dueDate != null && dueDate.isBefore(DateTime.now())) {
      throw Exception("Due date can't be in the past");
    }

    final task = TaskModel(
      title: title,
      category: this.title,
      completed: false,
      dueDate: dueDate,
    );
    task.sourceCategory = this;
    _tasks.add(task);
    _updateProgress();
  }

  void addTask(TaskModel task) {
    task.sourceCategory ??= this;
    _tasks.add(task);
    _updateProgress();
  }

  void clearTasks() {
    _tasks.clear();
    _updateProgress();
  }

  void toggleTaskCompletion(int taskIndex) {
    if (taskIndex < 0 || taskIndex >= _tasks.length) {
      throw Exception('No task with this index: $taskIndex');
    }

    _tasks[taskIndex].toggleCompleted();
    _updateProgress();
  }

  void deleteTask(int taskIndex) {
    if (taskIndex < 0 || taskIndex >= _tasks.length) {
      throw Exception('No task with this index: $taskIndex');
    }

    _tasks.removeAt(taskIndex);
    _updateProgress();
  }

  void deleteTaskByReference(TaskModel task) {
    final index = _tasks.indexOf(task);
    if (index == -1) return;

    _tasks.removeAt(index);
    _updateProgress();
  }

  int get tasksCount => _tasks.length;

  int get completedTasksCount {
    return _tasks.where((task) => task.completed).length;
  }
}
