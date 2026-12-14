enum Priority { low, medium, high }
const defaultProject = 'Non classée';

class Task {
  Task({
    required this.title,
    this.isDone = false,
    this.description = '',
    required this.dueDate,
    this.project = defaultProject,
    this.priority = Priority.medium,
    this.members = const [],          // dans le constructeur
  });

  Task copyWith({bool? isDone, String? project}) {
  return Task(
    title: title,
    dueDate: dueDate,
    description: description,
    project: project ?? this.project,
    priority: priority,
    isDone: isDone ?? this.isDone,
    members: members,
  );
}

  final String title;
  final bool isDone;
  final String description;
  final DateTime dueDate ;
  final String project;
  final Priority priority;
  final List<String> members;

  
}