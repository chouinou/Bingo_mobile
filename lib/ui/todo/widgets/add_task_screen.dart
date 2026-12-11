import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/task.dart';
import 'package:bingo_mobile/ui/todo/view_models/task_list.dart';
import 'package:bingo_mobile/ui/todo/view_models/project_list.dart';

class AddTaskScreen extends ConsumerStatefulWidget {
  const AddTaskScreen({super.key, this.initialTitle = '', this.task});
  final String initialTitle;
  final Task? task; //if null -> new task

  @override
  ConsumerState<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends ConsumerState<AddTaskScreen> {
  late final _titleController = TextEditingController(
    text: widget.task?.title ?? widget.initialTitle);

  @override
  void initState() {
    super.initState();
    final task = widget.task;
    if (task != null) {
      _descriptionController.text = task.description;
      _dueDate = task.dueDate;
      _priority = task.priority;
      _project = task.project;
      _members.addAll(task.members);
    }
  }
  
  DateTime _dueDate = DateTime.now();
  Priority _priority = Priority.medium;
  final _descriptionController = TextEditingController();
  String _project = defaultProject;
  final List<String> _members = [];

  @override
  void dispose() {
    _titleController.dispose(); 
    _descriptionController.dispose();
    super.dispose();
  }
  
  Future<void> _pickDate() async {
  final date = await showDatePicker(
    context: context,
    initialDate: _dueDate,
    firstDate: DateTime(2020),
    lastDate: DateTime(2100),
  );
  if (date == null || !mounted) return; // annulé ou écran fermé

  setState(() {
    _dueDate = DateTime(date.year, date.month, date.day,
        _dueDate.hour, _dueDate.minute);
  });
}

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dueDate),
    );
    if (time == null || !mounted) return;

    setState(() {
      _dueDate = DateTime(_dueDate.year, _dueDate.month, _dueDate.day,
          time.hour, time.minute);
    });
  }

  void _save() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ajoute un titre à ta tâche.')),
      );
      return;
    }

    final newTask = Task(
      title: _titleController.text.trim(),
      description: _descriptionController.text,
      dueDate: _dueDate,
      priority: _priority,
      project: _project,
      isDone: widget.task?.isDone ?? false,
      members: [..._members],
    );

    final actions = ref.read(taskListProvider.notifier);
    final oldTask = widget.task;

    if (oldTask == null) {
      actions.add(newTask);
    } else {
      actions.update(oldTask, newTask);
    }

    Navigator.pop(context);
    }

  Widget _priorityButton(Priority value, String label, Color color) {
    final selected = _priority == value;

    return Expanded(
      child: OutlinedButton(
        onPressed: () => setState(() => _priority = value),
        style: OutlinedButton.styleFrom(
          backgroundColor: selected ? color : Colors.white,
          foregroundColor: selected ? Colors.white : color,
          side: BorderSide(color: color),
        ),
        child: Text(label),
      ),
    );
  }

  // round shaped fields
  InputDecoration _fieldStyle(String hint) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: BorderSide.none,
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.task == null ? 'Ajouter une tâche' : 'Modifier la tâche')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: _fieldStyle('Titre'),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: _fieldStyle('Description'),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today),
                  label: Text('${_dueDate.day}/${_dueDate.month}/${_dueDate.year}'),
                ),

                const SizedBox(width: 12),

                OutlinedButton.icon(
                  onPressed: _pickTime,
                  icon: const Icon(Icons.access_time),
                  label: Text(TimeOfDay.fromDateTime(_dueDate).format(context)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _priorityButton(Priority.low, 'Basse', Colors.green),
                const SizedBox(width: 8),
                _priorityButton(Priority.medium, 'Moyenne', Colors.orange),
                const SizedBox(width: 8),
                _priorityButton(Priority.high, 'Haute', Colors.red),
              ],
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: _project,
              isExpanded: true,
              items: [
                for (final name in ref.watch(projectListProvider))
                  DropdownMenuItem(value: name, child: Text(name)),
              ],
              onChanged: (value) => setState(() => _project = value!),
            ),
            const SizedBox(height: 20),

            const Text('Membres'),
            Wrap(
              spacing: 8,
              children: [
                for (final name in ['Oriane', 'Mathieu', 'Matthieu'])
                  FilterChip(
                    label: Text(name),
                    selected: _members.contains(name),
                    onSelected: (checked) => setState(() {
                      if (checked) {
                        _members.add(name);
                      } else {
                        _members.remove(name);
                      }
                    }),
                  ),
              ],
            ),
            
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF1850E),
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(56),
              ),
              child: Text(widget.task == null ? 'Créer la tâche' : 'Modifier la tâche'),
            ),
          ],
        ),
      ),
    );
  }
}