import 'package:flutter/material.dart';

/// Tingkat prioritas untuk setiap tugas mahasiswa.
enum TaskPriority {
  low('Rendah'),
  medium('Sedang'),
  high('Tinggi');

  const TaskPriority(this.label);

  /// Label yang ditampilkan pada UI.
  final String label;
}

/// Filter status tugas pada halaman daftar tugas.
enum TaskFilter {
  all('Semua'),
  pending('Belum Selesai'),
  completed('Selesai');

  const TaskFilter(this.label);

  /// Label yang ditampilkan pada chip filter.
  final String label;
}

/// Representasi immutable dari sebuah tugas mahasiswa.
@immutable
class TaskModel {
  const TaskModel({
    required this.id,
    required this.title,
    required this.priority,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final TaskPriority priority;
  final bool isCompleted;

  /// Mengembalikan salinan [TaskModel] dengan properti yang diperbarui.
  TaskModel copyWith({
    String? id,
    String? title,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskModel &&
        other.id == id &&
        other.title == title &&
        other.priority == priority &&
        other.isCompleted == isCompleted;
  }

  @override
  int get hashCode => Object.hash(id, title, priority, isCompleted);
}
