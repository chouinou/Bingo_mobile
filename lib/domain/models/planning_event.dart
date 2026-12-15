class PlanningEvent {
  const PlanningEvent({
      required this.id,
      required this.title,
      this.description = '',
      required this.start,
      required this.end,
      this.participantIds = const [],
      required this.createdBy,
  });

  final String id;
  final String title;
  final String description;
  final DateTime start;
  final DateTime end;
  final List<String> participantIds;
  final String createdBy;
}