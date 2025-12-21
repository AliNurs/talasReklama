import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class FilterBottomSheet extends StatefulWidget {
  final Function(List<String>) onApply;
  final List<String> initialSelected;

  const FilterBottomSheet({
    super.key,
    required this.onApply,
    this.initialSelected = const [],
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  final List<String> _categories = [
    'Транспорт',
    'Электроника',
    'Одежда и обувь',
    'Мебель',
    'Недвижимость',
    'Услуги',
    'Работа',
  ];

  late Set<String> _selectedCategories;
  late bool _selectAll;

  @override
  void initState() {
    super.initState();
    _selectedCategories = Set.from(widget.initialSelected);
    _selectAll = _selectedCategories.length == _categories.length;
  }

  void _toggleSelectAll() {
    setState(() {
      _selectAll = !_selectAll;
      if (_selectAll) {
        _selectedCategories = Set.from(_categories);
      } else {
        _selectedCategories.clear();
      }
    });
  }

  void _toggleCategory(String category) {
    setState(() {
      if (_selectedCategories.contains(category)) {
        _selectedCategories.remove(category);
      } else {
        _selectedCategories.add(category);
      }
      _selectAll = _selectedCategories.length == _categories.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      builder: (context, scrollController) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Категории',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                _buildCheckboxTile(
                  label: 'Выбрать все',
                  isSelected: _selectAll,
                  onTap: _toggleSelectAll,
                  isSelectAll: true,
                ),
                const Divider(height: 24),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: _categories
                        .map(
                          (category) => _buildCheckboxTile(
                            label: category,
                            isSelected: _selectedCategories.contains(category),
                            onTap: () => _toggleCategory(category),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApply(_selectedCategories.toList());
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.yellow,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Поиск (${_selectedCategories.length})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckboxTile({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    bool isSelectAll = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle, // Круглый чекбокс
                color: isSelected ? AppColors.yellow : Colors.white,
                border: Border.all(
                  color: isSelected ? AppColors.yellow : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
