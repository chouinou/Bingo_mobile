import 'package:material_ui/material_ui.dart';
import 'package:bingo_mobile/ui/core/AppScaffold.dart';
import 'package:bingo_mobile/domain/models/task.dart';
import 'package:bingo_mobile/ui/todo/view_models/task_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/ui/todo/widgets/add_task_screen.dart';
import 'package:bingo_mobile/ui/todo/widgets/task_template_screen.dart';
import 'package:bingo_mobile/ui/todo/view_models/project_list.dart';

class TodoListScreen extends ConsumerWidget {
  const TodoListScreen({super.key});

  Widget _taskTile(BuildContext context, Task task, WidgetRef ref) {
    return Dismissible(
      key: ObjectKey(task),
      background: Container(color: Colors.red),
      onDismissed: (_) => ref.read(taskListProvider.notifier).remove(task),
      child: ListTile(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddTaskScreen(task: task)),
        ),
        leading: Checkbox(
          value: task.isDone,
          onChanged: (_) => ref.read(taskListProvider.notifier).toggle(task),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          'Fin : le ${task.dueDate.day}/${task.dueDate.month}'
          '${task.members.isEmpty ? '' : '\n${task.members.join(', ')}'}',
        ),
        trailing: Icon(
          Icons.flag,
          color: switch (task.priority) {
            Priority.low => Colors.green,
            Priority.medium => Colors.orange,
            Priority.high => Colors.red,
          },
        ),
      ),
    );
  }

  Future<void> _addProject(BuildContext context, WidgetRef ref) async {
    var name = '';
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Nouvelle catégorie'),
        content: TextField(autofocus: true, onChanged: (v) => name = v),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, name),
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
    if (result != null) ref.read(projectListProvider.notifier).add(result);
  }


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskListProvider);
    final projects = ref.watch(projectListProvider);
    return AppScaffold(
      title: 'Les tâches',
      selectedIndex: 4,
      actions: [                  // nouveau bloc
        IconButton(
          icon: const Icon(Icons.dashboard_customize_outlined),
          tooltip: 'Modèles',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TaskTemplateScreen()),
          ),
        ),
        IconButton(
            icon: const Icon(Icons.create_new_folder_outlined),
            tooltip: 'Nouvelle catégorie',
            onPressed: () => _addProject(context, ref),
        ),
      ],
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddTaskScreen()),
        ),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final project in projects)
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    title: Text(
                      project,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    trailing: project == 'Personnel'
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: 'Supprimer la catégorie',
                            onPressed: () {
                              ref.read(taskListProvider.notifier).moveToDefault(project);
                              ref.read(projectListProvider.notifier).remove(project);
                            },
                          ),
                  ),
                  for (final task in tasks.where((t) => t.project == project))
                    _taskTile(context, task, ref),
                ],
              ),
            ),
        ],
      ),    
    );
  }
}