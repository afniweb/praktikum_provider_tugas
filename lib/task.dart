class Task {
  final int? id;
  final String title;
  final bool isDone;
  final String? updatedAt;
  final bool isSynced;

  const Task({
    this.id,
    required this.title,
    this.isDone = false,
    this.updatedAt,
    this.isSynced = false,
  });

  Task copyWith({
    int? id,
    String? title,
    bool? isDone,
    String? updatedAt,
    bool? isSynced,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      updatedAt: updatedAt ?? this.updatedAt,
      isSynced: isSynced ?? this.isSynced,
    );
  }
}