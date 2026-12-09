import 'package:flutter/material.dart';

import '../../models/task_model.dart';

/// Deretan chip untuk menyaring daftar tugas berdasarkan status.
class TaskFilterBar extends StatelessWidget {
  const TaskFilterBar({
    super.key,
    required this.activeFilter,
    required this.onFilterSelected,
  });

  final TaskFilter activeFilter;
  final ValueChanged<TaskFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: TaskFilter.values.map((filter) {
          final isSelected = filter == activeFilter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter.label),
              selected: isSelected,
              onSelected: (_) => onFilterSelected(filter),
              showCheckmark: false,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
