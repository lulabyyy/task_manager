import 'dart:io';

import 'package:task_manager/task_manager.dart';

void main(List<String> arguments) async {
  final manager = TaskManager();
  //add
  final t1 = manager.addTask('Buy groceries', description: 'Milk, eggs, bread');
  final t2 = manager.addTask('Call Alice', description: 'Discuss project');
  
  //update
  // manager.updateTask(t1.id, title: 'Buy groceries and snacks');

  // manager.updateTask(t1.id, description: 'Milk, eggs, bread, chips', completed: true);

  // manager.updateTask(t2.id, completed: false);

  // final ok = manager.updateTask(t1.id, title: 'Another title');
  // if (!ok) print('Task not found');

  
  //delete
  // manager.deleteTask(t1.id);
  // manager.deleteTask(t2.id);


  print('Added tasks:');
  for (final t in manager.tasks) {
    print('- ${t.id}: ${t.title} (${t.description})');
  }

  manager.updateTask(t1.id, completed: true);
  print('\nAfter marking first task completed:');
  for (final t in manager.tasks) {
    print('- ${t.title} [completed=${t.completed}]');
  }

  final results = manager.findByTitle('call');
  print('\nSearch "call" found: ${results.map((r) => r.title).join(', ')}');

  final jsonPath = Directory.current.path + '/tasks.json';
  await manager.saveToFile(jsonPath);
  print('\nSaved tasks to $jsonPath');

  // Demonstrate load
  final manager2 = TaskManager();
  await manager2.loadFromFile(jsonPath);
  print('\nLoaded tasks in new manager:');
  for (final t in manager2.tasks) {
    print('- ${t.title} [completed=${t.completed}]');
  }
}
