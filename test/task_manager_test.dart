import 'dart:io';

import 'package:task_manager/task_manager.dart';
import 'package:test/test.dart';

void main() {
  test('task CRUD and persistence', () async {
    final manager = TaskManager();

    // Add
    final t1 = manager.addTask('Task One', description: 'First');
    final t2 = manager.addTask('Task Two', description: 'Second');

    expect(manager.tasks.length, 2);

    // Update
    final updated = manager.updateTask(t1.id, title: 'Task 1 Updated', completed: true);
    expect(updated, isTrue);
    final found1 = manager.tasks.firstWhere((t) => t.id == t1.id);
    expect(found1.title, 'Task 1 Updated');
    expect(found1.completed, isTrue);

    // Search by title (case-insensitive, substring)
    final results = manager.findByTitle('task');
    expect(results.length, 2);
    final r2 = manager.findByTitle('updated');
    expect(r2.length, 1);

    // Delete
    final deleted = manager.deleteTask(t2.id);
    expect(deleted, isTrue);
    expect(manager.tasks.length, 1);

    // Save and load from temp file
    final tempDir = await Directory.systemTemp.createTemp('task_manager_test');
    final file = File('${tempDir.path}/tasks.json');
    await manager.saveToFile(file.path);

    final manager2 = TaskManager();
    await manager2.loadFromFile(file.path);
    expect(manager2.tasks.length, 1);
    expect(manager2.tasks.first.title, 'Task 1 Updated');

    // cleanup
    await tempDir.delete(recursive: true);
  });
}
