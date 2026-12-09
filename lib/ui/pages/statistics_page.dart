import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/task_cubit.dart';
import '../../cubit/task_state.dart';
import '../widgets/error_task_view.dart';

/// Halaman statistik produktivitas yang tersinkronisasi otomatis dengan TaskCubit.
class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        return switch (state) {
          TaskInitial() || TaskLoading() => const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Menyiapkan statistik produktivitas...'),
              ],
            ),
          ),
          TaskError(:final message) => ErrorTaskView(
            message: message,
            onRetry: () => context.read<TaskCubit>().loadInitialTasks(),
          ),
          TaskLoaded() => _StatisticsContent(state: state),
        };
      },
    );
  }
}

class _StatisticsContent extends StatelessWidget {
  const _StatisticsContent({required this.state});

  final TaskLoaded state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final progressValue = state.progressPercentage / 100.0;
    final progressText = '${state.progressPercentage.toStringAsFixed(0)}%';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progres Penyelesaian',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        progressText,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progressValue,
                    minHeight: 12,
                    backgroundColor: colorScheme.surfaceContainerHighest,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  state.totalTasks == 0
                      ? 'Belum ada tugas yang tercatat.'
                      : '${state.completedTasks} dari ${state.totalTasks} tugas telah diselesaikan.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _StatMetricCard(
                label: 'Total Tugas',
                value: state.totalTasks.toString(),
                icon: Icons.assignment_outlined,
                containerColor: colorScheme.primaryContainer,
                contentColor: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatMetricCard(
                label: 'Selesai',
                value: state.completedTasks.toString(),
                icon: Icons.check_circle_outline_rounded,
                containerColor: colorScheme.tertiaryContainer,
                contentColor: colorScheme.onTertiaryContainer,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _StatMetricCard(
          label: 'Tertunda (Belum Selesai)',
          value: state.pendingTasks.toString(),
          icon: Icons.pending_actions_rounded,
          containerColor: colorScheme.secondaryContainer,
          contentColor: colorScheme.onSecondaryContainer,
        ),
      ],
    );
  }
}

class _StatMetricCard extends StatelessWidget {
  const _StatMetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.containerColor,
    required this.contentColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color containerColor;
  final Color contentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: containerColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: contentColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
