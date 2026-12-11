import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/task.dart';

class TaskList extends Notifier<List<Task>> {
  @override
  // Fake list build
  List<Task> build() => [
    Task(title: 'Faire les courses', dueDate: DateTime.now()),
    Task(title: 'Faire encore des trucs', dueDate: DateTime.now()),
  ];

  void toggle(Task task) {
    state = [
      for (final t in state)
        if (t == task) t.copyWith(isDone: !t.isDone) else t,
    ];
  }

  void add(Task task) {
  state = [...state, task];
  }

  void remove(Task task) {
    state = state.where((t) => t != task).toList();
  }

  void update(Task oldTask, Task newTask) {
    state = [
      for (final t in state)
        if (t == oldTask) newTask else t,
    ];
  }

  void moveToDefault(String project) {
  state = [
    for (final t in state)
      if (t.project == project) t.copyWith(project: defaultProject) else t,
  ];
}
}

final taskListProvider = NotifierProvider<TaskList, List<Task>>(TaskList.new);