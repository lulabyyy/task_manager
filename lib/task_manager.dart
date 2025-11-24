import 'dart:convert';
import 'dart:io';

/// Simple Task model.
class Task {
  final String id;
  String title;
  String description;
  bool completed;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.completed = false,
  });

  factory Task.create({required String title, String description = ''}) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    return Task(id: id, title: title, description: description);
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      completed: json['completed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'completed': completed,
      };
}

/// In-memory Task manager with JSON persistence helpers.
class TaskManager {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  /// Add a new task and return it.
  Task addTask(String title, {String description = ''}) {
    final task = Task.create(title: title, description: description);
    _tasks.add(task);
    return task;
  }

  /// Update fields of an existing task. Returns true if updated.
  bool updateTask(String id, {String? title, String? description, bool? completed}) {
    final idx = _tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return false;
    final t = _tasks[idx];
    if (title != null) t.title = title;
    if (description != null) t.description = description;
    if (completed != null) t.completed = completed;
    return true;
  }

  /// Find tasks whose title contains the query (case-insensitive).
  List<Task> findByTitle(String query) {
    final q = query.toLowerCase();
    return _tasks.where((t) => t.title.toLowerCase().contains(q)).toList();
  }

  /// Delete a task by id. Returns true if deleted.
  bool deleteTask(String id) {
    final idx = _tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return false;
    _tasks.removeAt(idx);
    return true;
  }

  /// Convert tasks list to JSON string.
  String toJson() => jsonEncode(_tasks.map((t) => t.toJson()).toList());

  /// Load tasks from JSON string (replaces current list).
  void loadFromJson(String jsonString) {
    final decoded = jsonDecode(jsonString) as List<dynamic>;
    _tasks
      ..clear()
      ..addAll(decoded.map((e) => Task.fromJson(e as Map<String, dynamic>)));
  }

  /// Save tasks to a file at [path]. Creates or overwrites the file.
  Future<void> saveToFile(String path) async {
    final file = File(path);
    await file.writeAsString(toJson());
  }

  /// Load tasks from a file at [path]. Throws if file is missing or invalid.
  Future<void> loadFromFile(String path) async {
    final file = File(path);
    final contents = await file.readAsString();
    loadFromJson(contents);
  }
}

// Keep the original calculate() for compatibility with the example package test.
int calculate() => 6 * 7;
