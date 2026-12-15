import 'dart:math' as math;

import 'package:bingo_mobile/domain/models/absence.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/domain/models/shift.dart';

//tolerance for weekly hours calculation (if needed ?)
const hoursTolerance = Duration.zero;

// up to 5 absences per week, an absence day substract 1/5 of the week time
const absenceDaysPerWeek = 5;

enum HoursStatus { under, ok, over }

class HoursReport {
  const HoursReport({required this.worked, required this.expected});

  final Duration worked;
  final Duration expected;

  Duration get difference => worked - expected;

  HoursStatus get status {
    if (difference.abs() <= hoursTolerance) return HoursStatus.ok;
    return difference.isNegative ? HoursStatus.under : HoursStatus.over;
  }
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
DateTime _nextDay(DateTime d) => DateTime(d.year, d.month, d.day + 1);

// 'from' included & 'to' excluded
HoursReport computeHours({
  required Employee employee,
  required List<Shift> shifts,
  required List<Absence> absences,
  required DateTime from,
  required DateTime to,
}) {
  // worked hours
  var worked = Duration.zero;
  for (final s in shifts) {
    if (s.employeeId == employee.id &&
        !s.start.isBefore(from) &&
        s.start.isBefore(to)) {
      worked += s.worked;
    }
  }

  // 2. expected : worked + absence 
  final weeklyMinutes = (employee.weeklyHours * 60).round();
  final myAbsences = absences.where((a) => a.employeeId == employee.id);

  var days = 0;
  var absentDays = 0;
  for (var day = _dateOnly(from); day.isBefore(to); day = _nextDay(day)) {
    days++;
    final isAbsent = myAbsences.any((a) =>
        !day.isBefore(_dateOnly(a.startDate)) &&
        !day.isAfter(_dateOnly(a.endDate)));
    if (isAbsent) absentDays++;
  }

  final expectedMinutes = weeklyMinutes * days / 7 -
      absentDays * weeklyMinutes / absenceDaysPerWeek;
  final expected = Duration(minutes: math.max(0, expectedMinutes.round()));

  return HoursReport(worked: worked, expected: expected);
}

// rest day = no shift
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