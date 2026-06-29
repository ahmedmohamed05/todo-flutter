import 'package:flutter/material.dart';
import 'package:project/app_engine.dart';
import 'package:project/colors.dart';

class CategoriesBar extends StatelessWidget {
  const CategoriesBar({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategorySelected,
    required this.onAddCategory,
  });

  final List<CategoryModel> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;
  final VoidCallback onAddCategory;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          'CATEGORIES',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.neutral_3,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (int index = 0; index < categories.length; index++)
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text(categories[index].title),
                      selected: selectedIndex == index,
                      onSelected: (_) => onCategorySelected(index),
                      selectedColor: AppColors.primary_2,
                      backgroundColor: AppColors.neutral,
                      labelStyle: TextStyle(
                        color: selectedIndex == index
                            ? AppColors.primary
                            : AppColors.secondary,
                        fontWeight: selectedIndex == index
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                IconButton(
                  onPressed: onAddCategory,
                  icon: const Icon(Icons.add_circle_outline),
                  color: AppColors.primary,
                  tooltip: 'Add category',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
