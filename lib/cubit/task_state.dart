import 'package:flutter/foundation.dart';

import '../models/task_model.dart';

/// Base state untuk manajemen tugas menggunakan sealed class Dart 3
/// agar seluruh state dapat ditangani secara exhaustive dengan switch.
@immutable
sealed class TaskState {
  const TaskState();
}

/// State awal sebelum daftar tugas dimuat.
final class TaskInitial extends TaskState {
  const TaskInitial();
}

/// State saat daftar tugas sedang dimuat.
final class TaskLoading extends TaskState {
  const TaskLoading();
}

/// State ketika daftar tugas berhasil dimuat dan siap dikelola.
final class TaskLoaded extends TaskState {
  TaskLoaded({
    required List<TaskModel> tasks,
    this.activeFilter = TaskFilter.all,
  }) : tasks = List.unmodifiable(tasks);

  /// Seluruh daftar tugas mahasiswa (immutable).
  final List<TaskModel> tasks;

  /// Filter status yang sedang aktif.
  final TaskFilter activeFilter;

  /// Daftar tugas yang sudah disaring berdasarkan [activeFilter].
  List<TaskModel> get filteredTasks {
    return switch (activeFilter) {
      TaskFilter.all => tasks,
      TaskFilter.pending => tasks.where((task) => !task.isCompleted).toList(),
      TaskFilter.completed => tasks.where((task) => task.isCompleted).toList(),
    };
  }

  /// Total seluruh tugas.
  int get totalTasks => tasks.length;

  /// Jumlah tugas yang sudah selesai.
  int get completedTasks => tasks.where((task) => task.isCompleted).length;

  /// Jumlah tugas yang belum selesai.
  int get pendingTasks => tasks.where((task) => !task.isCompleted).length;

  /// Persentase progres penyelesaian tugas (0.0 hingga 100.0).
  double get progressPercentage {
    if (tasks.isEmpty) return 0.0;
    return (completedTasks / totalTasks) * 100.0;
  }

  /// Mengembalikan salinan [TaskLoaded] dengan data yang diperbarui.
  TaskLoaded copyWith({
    List<TaskModel>? tasks,
    TaskFilter? activeFilter,
  }) {
    return TaskLoaded(
      tasks: tasks ?? this.tasks,
      activeFilter: activeFilter ?? this.activeFilter,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskLoaded &&
        listEquals(other.tasks, tasks) &&
        other.activeFilter == activeFilter;
  }

  @override
  int get hashCode => Object.hash(Object.hashAll(tasks), activeFilter);
}

/// State ketika terjadi kegagalan saat memuat daftar tugas.
final class TaskError extends TaskState {
  const TaskError(this.message);

  /// Pesan kesalahan yang ditampilkan kepada pengguna.
  final String message;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
