import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/todo/view_models/task_list.dart';

class MyTasksCard extends ConsumerWidget {
  const MyTasksCard({super.key, required this.memberName, required this.today});

  final String memberName;
  final DateTime today;

  DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayOnly = _dateOnly(today);

    final tasks = ref.watch(taskListProvider).where((t) {
      if (t.isDone) return false;
      if (!t.members.contains(memberName)) return false;
      return !_dateOnly(t.dueDate).isAfter(todayOnly);
    }).toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Mes tâches',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          if (tasks.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text("Rien d'urgent 🎉",
                  style: TextStyle(color: Colors.grey)),
            ),
          for (final t in tasks)
            CheckboxListTile(
              value: t.isDone,
              onChanged: (_) => ref.read(taskListProvider.notifier).toggle(t),
              title: Text(t.title),
              subtitle: _dateOnly(t.dueDate).isBefore(todayOnly)
                  ? Text('En retard · ${formatDay(t.dueDate)}',
                      style: const TextStyle(color: Colors.red))
                  : const Text("Pour aujourd'hui"),
            ),
          TextButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/To_dos'),
            child: const Text('Voir toutes les tâches'),
          ),
        ],
      ),
    );
  }
}