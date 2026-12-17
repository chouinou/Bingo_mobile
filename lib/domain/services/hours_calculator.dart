import 'dart:math' as math;

import 'package:bingo_mobile/domain/models/absence.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/domain/models/shift.dart';

// Tolerance to the effective worked time (needed ?)
const hoursTolerance = Duration.zero;

// an absence decount 1/5 of working week time
const absenceDaysPerWeek = 5;

// one month = 52 weeks ÷ 12 (35 h → 151 h 40).
const monthlyFactor = 52 / 12;

enum HoursStatus { under, ok, over }

class HoursReport {
  const HoursReport({required this.worked, required this.expected});

  final Duration worked;   // réalisées
  final Duration expected; // attendues

  Duration get difference => worked - expected;

  HoursStatus get status {
    if (difference.abs() <= hoursTolerance) return HoursStatus.ok;
    return difference.isNegative ? HoursStatus.under : HoursStatus.over;
  }
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
DateTime _nextDay(DateTime d) => DateTime(d.year, d.month, d.day + 1);

// `from` (included) et `to` (excluded).
Duration _workedHours(
    Employee employee, List<Shift> shifts, DateTime from, DateTime to) {
  var worked = Duration.zero;
  for (final s in shifts) {
    if (s.employeeId == employee.id &&
        !s.start.isBefore(from) &&
        s.start.isBefore(to)) {
      worked += s.worked;
    }
  }
  return worked;
}

// number of absent days
int _absentDays(
    Employee employee, List<Absence> absences, DateTime from, DateTime to) {
  final mine = absences.where((a) => a.employeeId == employee.id);
  var count = 0;
  for (var day = _dateOnly(from); day.isBefore(to); day = _nextDay(day)) {
    final isAbsent = mine.any((a) =>
        !day.isBefore(_dateOnly(a.startDate)) &&
        !day.isAfter(_dateOnly(a.endDate)));
    if (isAbsent) count++;
  }
  return count;
}

bool absenceCoversDay(Absence a, DateTime day) {
  final d = _dateOnly(day);
  return !d.isBefore(_dateOnly(a.startDate)) &&
      !d.isAfter(_dateOnly(a.endDate));
}

int _daysBetween(DateTime from, DateTime to) {
  var days = 0;
  for (var day = _dateOnly(from); day.isBefore(to); day = _nextDay(day)) {
    days++;
  }
  return days;
}

// work time can be on any week day
HoursReport computeHours({
  required Employee employee,
  required List<Shift> shifts,
  required List<Absence> absences,
  required DateTime from,
  required DateTime to,
}) {
  final weeklyMinutes = (employee.weeklyHours * 60).round();
  final days = _daysBetween(from, to);
  final absentDays = _absentDays(employee, absences, from, to);

  final expectedMinutes = weeklyMinutes * days / 7 -
      absentDays * weeklyMinutes / absenceDaysPerWeek;

  return HoursReport(
    worked: _workedHours(employee, shifts, from, to),
    expected: Duration(minutes: math.max(0, expectedMinutes.round())),
  );
}

// for the whole month
HoursReport computeMonthlyHours({
  required Employee employee,
  required List<Shift> shifts,
  required List<Absence> absences,
  required DateTime month,
}) {
  final from = DateTime(month.year, month.month, 1);
  final to = DateTime(month.year, month.month + 1, 1);

  final weeklyMinutes = (employee.weeklyHours * 60).round();
  final absentDays = _absentDays(employee, absences, from, to);

  final expectedMinutes = weeklyMinutes * monthlyFactor -
      absentDays * weeklyMinutes / absenceDaysPerWeek;

  return HoursReport(
    worked: _workedHours(employee, shifts, from, to),
    expected: Duration(minutes: math.max(0, expectedMinutes.round())),
  );
}

// an absence day is considered a rest day
// two consecutive rest days, the first one falling in [from, to)
bool hasTwoConsecutiveRestDays({
  required Employee employee,
  required List<Shift> shifts,
  required DateTime from,
  required DateTime to,
}) {
  final workedDays = <DateTime>{
    for (final s in shifts)
      if (s.employeeId == employee.id) _dateOnly(s.start),
  };

  bool isRest(DateTime day) => !workedDays.contains(day);

  for (var day = _dateOnly(from); day.isBefore(to); day = _nextDay(day)) {
    if (isRest(day) && isRest(_nextDay(day))) return true;
  }
  return false;
}