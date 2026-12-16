import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/absence.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/domain/models/planning_event.dart';
import 'package:bingo_mobile/domain/models/shift.dart';
import 'package:bingo_mobile/domain/services/hours_calculator.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/schedule/view_models/absence_list.dart';
import 'package:bingo_mobile/ui/schedule/view_models/event_list.dart';
import 'package:bingo_mobile/ui/schedule/view_models/shift_list.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_absence_screen.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_event_screen.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_shift_screen.dart';
import 'package:bingo_mobile/ui/core/app_scaffold.dart';

const _shiftColor = Color(0xFFF1850E);
const _absenceColor = Color(0xFF7B8794);
const _eventColor = Color(0xFF2F7D6D);
const _weekdayLabels = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selected = _today();

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void _changeMonth(int months) {
    setState(() {
      _month = DateTime(_month.year, _month.month + months);
      _selected = _month; // le 1er du nouveau mois
    });
  }

  void _open(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Widget _dot(Color color) {
    return Container(
      width: 6,
      height: 6,
      margin: const EdgeInsets.symmetric(horizontal: 1.5),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _dayCell(DateTime day, List<Shift> shifts, List<Absence> absences,
      List<PlanningEvent> events) {
    final inMonth = day.month == _month.month;
    final selected = isSameDay(day, _selected);
    final today = isSameDay(day, DateTime.now());

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selected = day),
        child: Container(
          height: 56,
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFBE3C8) : null,
            borderRadius: BorderRadius.circular(12),
            border: today ? Border.all(color: _shiftColor) : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${day.day}',
                style: TextStyle(
                  color: inMonth ? null : Colors.grey.shade400,
                  fontWeight: selected ? FontWeight.bold : null,
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 6,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (shifts.any((s) => isSameDay(s.start, day)))
                      _dot(_shiftColor),
                    if (absences.any((a) => absenceCoversDay(a, day)))
                      _dot(_absenceColor),
                    if (events.any((e) => isSameDay(e.start, day)))
                      _dot(_eventColor),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _weeks(List<Shift> shifts, List<Absence> absences,
      List<PlanningEvent> events) {
    final first = DateTime(_month.year, _month.month, 1);
    final offset = first.weekday - 1;
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final weekCount = ((offset + daysInMonth) / 7).ceil();
    final gridStart = DateTime(first.year, first.month, first.day - offset);

    return [
      for (var w = 0; w < weekCount; w++)
        Row(
          children: [
            for (var d = 0; d < 7; d++)
              _dayCell(
                DateTime(gridStart.year, gridStart.month,
                    gridStart.day + w * 7 + d),
                shifts,
                absences,
                events,
              ),
          ],
        ),
    ];
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      children: [
        _dot(color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
        const SizedBox(width: 12),
      ],
    );
  }

  List<Widget> _details(List<Shift> shifts, List<Absence> absences,
      List<PlanningEvent> events) {
    final dayEvents = events.where((e) => isSameDay(e.start, _selected)).toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    final dayShifts = shifts.where((s) => isSameDay(s.start, _selected)).toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    final dayAbsences =
        absences.where((a) => absenceCoversDay(a, _selected)).toList();

    return [
      Text(
        '${weekdayName(_selected)} ${formatDay(_selected)}',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),

      for (final e in dayEvents)
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event, color: _eventColor),
          title: Text(e.title),
          isThreeLine: true,
          subtitle: Text(
            '${formatHour(e.start)} – ${formatHour(e.end)}\n'
            '${e.participantIds.isEmpty ? 'Tout le monde' : e.participantIds.map(employeeName).join(', ')}',
          ),
          onTap: () => _open(AddEventScreen(event: e)),
        ),

      for (final s in dayShifts)
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.schedule, color: _shiftColor),
          title: Text(employeeName(s.employeeId)),
          isThreeLine: true,
          subtitle: Text(
            '${formatHour(s.start)} – ${formatHour(s.end)}\n${s.location}',
          ),
          trailing: Text(
            formatDuration(s.worked),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () => _open(AddShiftScreen(shift: s)),
        ),

      for (final a in dayAbsences)
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.beach_access_outlined, color: _absenceColor),
          title: Text(employeeName(a.employeeId)),
          subtitle: Text(a.type.label),
          onTap: () => _open(AddAbsenceScreen(absence: a)),
        ),

      if (dayEvents.isEmpty && dayShifts.isEmpty && dayAbsences.isEmpty)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'Rien de prévu ce jour-là.',
            style: TextStyle(color: Colors.grey),
          ),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final shifts = ref.watch(shiftListProvider);
    final absences = ref.watch(absenceListProvider);
    final events = ref.watch(eventListProvider);

    return AppScaffold(
      title: 'Calendrier général',
      selectedIndex: 4,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: 'Mois précédent',
                onPressed: () => _changeMonth(-1),
              ),
              Text(
                formatMonth(_month),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Mois suivant',
                onPressed: () => _changeMonth(1),
              ),
            ],
          ),
          Row(
            children: [
              for (final label in _weekdayLabels)
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
          ..._weeks(shifts, absences, events),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _legendItem(_shiftColor, 'Créneaux'),
              _legendItem(_absenceColor, 'Absences'),
              _legendItem(_eventColor, 'Événements'),
            ],
          ),
          const Divider(height: 32),
          ..._details(shifts, absences, events),
        ],
      ),
    );
  }
}