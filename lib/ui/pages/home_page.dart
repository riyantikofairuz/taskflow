import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/task_cubit.dart';
import '../../cubit/task_state.dart';
import '../widgets/add_task_sheet.dart';
import 'statistics_page.dart';
import 'task_list_page.dart';

/// Shell utama aplikasi dengan Material 3 NavigationBar dan BlocListener error.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  void _openAddTaskSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const AddTaskSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<TaskCubit, TaskState>(
      listener: (context, state) {
        if (state is TaskError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message),
                behavior: SnackBarBehavior.floating,
                backgroundColor: colorScheme.error,
              ),
            );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_currentIndex == 0 ? 'TaskFlow' : 'Statistik'),
          actions: [
            if (_currentIndex == 0)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton.icon(
                  onPressed: () => context
                      .read<TaskCubit>()
                      .loadInitialTasks(simulateError: true),
                  icon: Icon(
                    Icons.warning_amber_rounded,
                    size: 18,
                    color: colorScheme.error,
                  ),
                  label: Text(
                    'Simulasi Gagal Muat',
                    style: TextStyle(color: colorScheme.error),
                  ),
                ),
              ),
          ],
        ),
        body: IndexedStack(
          index: _currentIndex,
          children: const [
            TaskListPage(),
            StatisticsPage(),
          ],
        ),
        floatingActionButton: _currentIndex == 0
            ? BlocBuilder<TaskCubit, TaskState>(
                builder: (context, state) {
                  if (state is! TaskLoaded) return const SizedBox.shrink();
                  return FloatingActionButton.extended(
                    onPressed: _openAddTaskSheet,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Tambah Tugas'),
                  );
                },
              )
            : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.checklist_rounded),
              label: 'Task List',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_rounded),
              label: 'Statistics',
            ),
          ],
        ),
      ),
    );
  }
}
