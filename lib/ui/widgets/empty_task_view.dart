import 'package:flutter/material.dart';

import '../../models/task_model.dart';

/// Tampilan ketika daftar tugas kosong atau tidak ada hasil sesuai filter.
class EmptyTaskView extends StatelessWidget {
  const EmptyTaskView({
    super.key,
    required this.activeFilter,
  });

  final TaskFilter activeFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final (title, subtitle) = switch (activeFilter) {
      TaskFilter.all => (
        'Belum ada tugas',
        'Tekan tombol + di bawah untuk menambahkan tugas kuliah pertamamu.',
      ),
      TaskFilter.pending => (
        'Tidak ada tugas tertunda',
        'Semua tugasmu sudah selesai. Pertahankan produktivitasmu!',
      ),
      TaskFilter.completed => (
        'Belum ada tugas selesai',
        'Tandai tugas yang sudah beres untuk melihatnya di sini.',
      ),
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.assignment_turned_in_outlined,
                size: 48,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
