import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/task_cubit.dart';
import '../../cubit/task_state.dart';
import '../widgets/empty_task_view.dart';
import '../widgets/error_task_view.dart';
import '../widgets/task_card.dart';
import '../widgets/task_filter_bar.dart';

/// Halaman daftar tugas mahasiswa dengan filter status, loading, empty, dan error state.
class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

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
                Text('Memuat daftar tugas...'),
              ],
            ),
          ),
          TaskError(:final message) => ErrorTaskView(
            message: message,
            onRetry: () => context.read<TaskCubit>().loadInitialTasks(),
          ),
          TaskLoaded(
            :final filteredTasks,
            :final activeFilter,
          ) =>
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TaskFilterBar(
                  activeFilter: activeFilter,
                  onFilterSelected: (filter) =>
                      context.read<TaskCubit>().filterByStatus(filter),
                ),
                Expanded(
                  child: filteredTasks.isEmpty
                      ? EmptyTaskView(activeFilter: activeFilter)
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                          itemCount: filteredTasks.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final task = filteredTasks[index];
                            return TaskCard(
                              task: task,
                              onToggle: () => context
                                  .read<TaskCubit>()
                                  .toggleTaskStatus(task.id),
                              onDelete: () =>
                                  context.read<TaskCubit>().deleteTask(task.id),
                            );
                          },
                        ),
                ),
              ],
            ),
        };
      },
    );
  }
}
