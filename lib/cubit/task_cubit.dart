import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/task_model.dart';
import 'task_state.dart';

/// Global state manager untuk mengelola daftar tugas, status, filter,
/// dan statistik produktivitas mahasiswa.
class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(const TaskInitial());

  int _idCounter = 4;

  static const List<TaskModel> _initialSampleTasks = [
    TaskModel(
      id: 'task_1',
      title: 'Kerjakan Laporan Praktikum 05 Flutter',
      priority: TaskPriority.high,
    ),
    TaskModel(
      id: 'task_2',
      title: 'Review Materi Cubit & State Management',
      priority: TaskPriority.medium,
      isCompleted: true,
    ),
    TaskModel(
      id: 'task_3',
      title: 'Diskusi Kelompok Proyek Mobile App',
      priority: TaskPriority.low,
    ),
  ];

  /// Memuat daftar tugas awal dengan simulasi loading selama 1 detik.
  /// Set [simulateError] ke `true` untuk menguji skenario gagal muat.
  Future<void> loadInitialTasks({bool simulateError = false}) async {
    emit(const TaskLoading());
    await Future<void>.delayed(const Duration(seconds: 1));
    if (isClosed) return;

    if (simulateError) {
      emit(
        const TaskError(
          'Gagal memuat daftar tugas. Periksa koneksi atau coba lagi.',
        ),
      );
      return;
    }

    emit(TaskLoaded(tasks: _initialSampleTasks));
  }

  /// Menambahkan tugas baru dengan [title] dan [priority] ke daftar tugas.
  void addTask(String title, TaskPriority priority) {
    final currentState = state;
    if (currentState is! TaskLoaded) return;

    final trimmedTitle = title.trim();
    if (trimmedTitle.length < 5) return;

    final newTask = TaskModel(
      id: 'task_${_idCounter++}',
      title: trimmedTitle,
      priority: priority,
    );

    emit(
      currentState.copyWith(
        tasks: [newTask, ...currentState.tasks],
      ),
    );
  }

  /// Mengubah status selesai/belum selesai dari tugas berdasarkan [id].
  void toggleTaskStatus(String id) {
    final currentState = state;
    if (currentState is! TaskLoaded) return;

    final updatedTasks = currentState.tasks.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }
      return task;
    }).toList();

    emit(currentState.copyWith(tasks: updatedTasks));
  }

  /// Menghapus tugas dari daftar berdasarkan [id].
  void deleteTask(String id) {
    final currentState = state;
    if (currentState is! TaskLoaded) return;

    final updatedTasks =
        currentState.tasks.where((task) => task.id != id).toList();

    emit(currentState.copyWith(tasks: updatedTasks));
  }

  /// Mengubah filter status tugas yang sedang aktif.
  void filterByStatus(TaskFilter filter) {
    final currentState = state;
    if (currentState is! TaskLoaded) return;

    emit(currentState.copyWith(activeFilter: filter));
  }
}
