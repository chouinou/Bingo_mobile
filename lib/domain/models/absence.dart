enum AbsenceType {
  leave('Congé'),
  sick('Maladie'),
  holiday('Jour férié'),
  other('Autre');

  const AbsenceType(this.label);
  final String label;
}

class Absence {
  const Absence ({
    required this.id,
    required this.employeeId,
    required this.startDate,
    required this.endDate,
    required this.type,
    required this.createdBy,
  });

  final String id;
  final String employeeId;
  final DateTime startDate;
  final DateTime endDate;
  final AbsenceType type;
  final String createdBy;  
}