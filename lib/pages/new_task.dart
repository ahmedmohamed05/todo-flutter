import 'package:flutter/material.dart';
import 'package:project/app_engine.dart';
import 'package:project/colors.dart';

class NewTaskPage extends StatefulWidget {
  const NewTaskPage({
    super.key,
    required this.categories,
    required this.initialCategoryIndex,
    required this.onTaskCreated,
  });

  final List<CategoryModel> categories;
  final int initialCategoryIndex;
  final Function(String title, int categoryIndex, DateTime? dueDate) onTaskCreated;

  @override
  State<NewTaskPage> createState() => _NewTaskPageState();
}

class _NewTaskPageState extends State<NewTaskPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _dateController = TextEditingController();
  DateTime? _selectedDate;
  late int _selectedCategoryIndex;

  @override
  void initState() {
    super.initState();
    _selectedCategoryIndex = widget.initialCategoryIndex;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        _dateController.text =
            '${pickedDate.month}/${pickedDate.day}/${pickedDate.year}';
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    widget.onTaskCreated(
      _titleController.text.trim(),
      _selectedCategoryIndex,
      _selectedDate,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'New Task',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        elevation: 1,
        shadowColor: Colors.grey,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.neutral_3),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TASK TITLE',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.neutral_3,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _titleController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'What needs to be done',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.neutral_3),
                    ),
                  ),
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return "Task can't be empty";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                const Text(
                  'CATEGORY',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.neutral_3,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  value: _selectedCategoryIndex,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: widget.categories.asMap().entries.map((entry) {
                    return DropdownMenuItem<int>(
                      value: entry.key,
                      child: Text(entry.value.title),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedCategoryIndex = value);
                    }
                  },
                ),
                const SizedBox(height: 24),
                const Text(
                  'DUE DATE',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.neutral_3,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _dateController,
                  readOnly: true,
                  onTap: _pickDate,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.neutral_2,
                    hintText: 'mm/dd/yyyy',
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.neutral_3),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(10),
        child: SizedBox(
          height: 50,
          child: FilledButton.icon(
            onPressed: _submit,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(10),
            ),
            icon: const Icon(Icons.add, size: 30),
            label: const Text(
              'Add Task',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
