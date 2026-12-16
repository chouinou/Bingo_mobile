import 'package:bingo_mobile/domain/models/absence.dart';
import 'package:bingo_mobile/domain/models/shift.dart';
import 'package:bingo_mobile/domain/services/hours_calculator.dart';

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

String? checkShift({
  required String employeeId,
  required DateTime start,
  required DateTime end,
  required List<Shift> shifts,
  required List<Absence> absences,
  String? ignoreShiftId,
}) {
  final day = _dateOnly(start);

  final isAbsent = absences.any(
    (a) => a.employeeId == employeeId && absenceCoversDay(a, day),
  );
  if (isAbsent) return 'Ce salarié est absent ce jour-là.';

  final overlaps = shifts.any(
    (s) =>
        s.employeeId == employeeId &&
        s.id != ignoreShiftId &&
        start.isBefore(s.end) &&
        s.start.isBefore(end),
  );
  if (overlaps) {
    return 'Ce salarié a déjà un créneau qui chevauche cet horaire.';
  }

  return null;
}

String? checkAbsence({
  required String employeeId,
  required DateTime startDate,
  required DateTime endDate,
  required List<Shift> shifts,
  required List<Absence> absences,
  String? ignoreAbsenceId,
}) {
  final from = _dateOnly(startDate);
  final to = _dateOnly(endDate);

  final hasShift = shifts.any((s) {
    final day = _dateOnly(s.start);
    return s.employeeId == employeeId &&
        !day.isBefore(from) &&
        !day.isAfter(to);
  });
  if (hasShift) return 'Ce salarié a déjà un créneau sur cette période.';

  final overlaps = absences.any(
    (a) =>
        a.employeeId == employeeId &&
        a.id != ignoreAbsenceId &&
        !from.isAfter(_dateOnly(a.endDate)) &&
        !to.isBefore(_dateOnly(a.startDate)),
  );
  if (overlaps) return 'Ce salarié a déjà une absence sur cette période.';

  return null;
}