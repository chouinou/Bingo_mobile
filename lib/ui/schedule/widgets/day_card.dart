import 'package:material_ui/material_ui.dart';
import 'package:bingo_mobile/domain/models/absence.dart';
import 'package:bingo_mobile/domain/models/planning_event.dart';
import 'package:bingo_mobile/domain/models/shift.dart';
import 'package:bingo_mobile/domain/services/hours_calculator.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_absence_screen.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_event_screen.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_shift_screen.dart';

class DayCard extends StatelessWidget {
  const DayCard({
    super.key,
    required this.day,
    required this.shifts,
    required this.absences,
    required this.events,
    this.title,
  });

  final DateTime day;
  final List<Shift> shifts;
  final List<Absence> absences;
  final List<PlanningEvent> events;
  final String? title; // par défaut : « Lundi 14 décembre »

  void _open(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final dayShifts = shifts.where((s) => isSameDay(s.start, day)).toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    final dayAbsences =
        absences.where((a) => absenceCoversDay(a, day)).toList();
    final dayEvents = events.where((e) => isSameDay(e.start, day)).toList()
      ..sort((a, b) => a.start.compareTo(b.start));

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title ?? '${weekdayName(day)} ${formatDay(day)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          for (final a in dayAbsences)
            ListTile(
              leading: const Icon(Icons.beach_access_outlined),
              title: Text(a.type.label),
              onTap: () => _open(context, AddAbsenceScreen(absence: a)),
            ),

          for (final s in dayShifts)
            ListTile(
              onTap: () => _open(context, AddShiftScreen(shift: s)),
              title: Text('${formatHour(s.start)} – ${formatHour(s.end)}'),
              isThreeLine: s.breakMinutes > 0,
              subtitle: Text(
                s.location +
                    (s.breakMinutes > 0
                        ? '\nPause : ${s.breakMinutes} min'
                        : ''),
              ),
              trailing: Text(
                formatDuration(s.worked),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

          for (final e in dayEvents)
            ListTile(
              leading: const Icon(Icons.event),
              title: Text(e.title),
              subtitle: Text('${formatHour(e.start)} – ${formatHour(e.end)}'),
              onTap: () => _open(context, AddEventScreen(event: e)),
            ),

          if (dayShifts.isEmpty && dayAbsences.isEmpty && dayEvents.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text('Rien de prévu', style: TextStyle(color: Colors.grey)),
            ),
        ],
      ),
    );
  }
}