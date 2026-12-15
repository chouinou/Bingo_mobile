class Shift {
  const Shift ({
    required this.id,
    required this.employeeId,
    required this.start,
    required this.end,
    this.breakMinutes = 0,
    required this.createdBy,
  });

  final String id;
  final String employeeId;
  final DateTime start;
  final DateTime end;
  final int breakMinutes;
  final String createdBy;

  Duration get worked =>
    end.difference(start) - Duration(minutes: breakMinutes);
}