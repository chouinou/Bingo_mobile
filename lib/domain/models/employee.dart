class Employee {
  const Employee({
    required this.id,
    required this.name,
    required this.weeklyHours,
  });

  final String id;
  final String name;
  final int weeklyHours;
} 

// temp : workers list
const employees = [
  Employee(id: 'oriane', name: 'Oriane', weeklyHours: 28),
  Employee(id: 'mathieu', name: 'Mathieu', weeklyHours: 5),
  Employee(id: 'matthieu', name: 'Matthieu', weeklyHours: 8),
];

String employeeName(String id) {
  for (final e in employees) {
    if (e.id == id) return e.name;
  }
  return id;
}