import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/domain/models/shift.dart';
import 'package:bingo_mobile/ui/core/app_scaffold.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/schedule/view_models/shift_list.dart';
import 'package:bingo_mobile/domain/services/hours_calculator.dart';
import 'package:bingo_mobile/ui/schedule/view_models/absence_list.dart';
import 'package:bingo_mobile/ui/schedule/widgets/hours_status.dart';
import 'package:bingo_mobile/ui/schedule/widgets/hours_recap_screen.dart';

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen> {
  // for test purpose = first employee connected
  String _employeeId = employees.first.id;
  DateTime _weekStart = _mondayOf(DateTime.now());

  static DateTime _mondayOf(DateTime d) =>
      DateTime(d.year, d.month, d.day - (d.weekday - 1));

  void _changeWeek(int weeks) {
    setState(() {
      _weekStart = DateTime(
          _weekStart.year, _weekStart.month, _weekStart.day + 7 * weeks);
    });
  }

  
  Widget _dayCard(DateTime day, List<Shift> shifts) {
    final dayShifts = shifts
        .where((s) => isSameDay(s.start, day))
        .toList();

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              '${weekdayName(day)} ${formatDay(day)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          if (dayShifts.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                'Aucun créneau',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else
            for (final s in dayShifts)
              ListTile(
                title: Text(
                  '${formatHour(s.start)} – ${formatHour(s.end)}',
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: Color(0xFFF1850E),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(s.location),
                        ),
                      ],
                    ),

                    if (s.breakMinutes > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'Pause : ${s.breakMinutes} min',
                        ),
                      ),
                  ],
                ),
                trailing: Text(
                  formatDuration(s.worked),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
        ],
      ),
    );
  }


  Widget _hoursCard(HoursReport report) {
    final color = hoursColor(report.status);
    final message = hoursMessage(report);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Heures de la semaine',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Réalisées : ${formatDuration(report.worked)}'),
            Text('Attendues : ${formatDuration(report.expected)}'),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _restAlert() {
    return Card(
      color: Colors.red.shade50,
      child: const ListTile(
        leading: Icon(Icons.warning_amber_rounded, color: Colors.red),
        title: Text('Repos insuffisant'),
        subtitle: Text('Pas deux jours de repos consécutifs cette semaine.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allShifts = ref.watch(shiftListProvider);
    final weekEnd =
        DateTime(_weekStart.year, _weekStart.month, _weekStart.day + 7);

    final shifts = allShifts
        .where((s) =>
            s.employeeId == _employeeId &&
            !s.start.isBefore(_weekStart) &&
            s.start.isBefore(weekEnd))
        .toList()
      ..sort((a, b) => a.start.compareTo(b.start));

    final employee = employees.firstWhere((e) => e.id == _employeeId);
    final report = computeHours(
      employee: employee,
      shifts: allShifts,
      absences: ref.watch(absenceListProvider),
      from: _weekStart,
      to: weekEnd,
    );
    final hasRest = hasTwoConsecutiveRestDays(
      employee: employee,
      shifts: allShifts,
      from: _weekStart,
      to: weekEnd,
    );

    return AppScaffold(
      title: 'Mon planning',
      selectedIndex: 3,
      actions: [
        IconButton(
          icon: const Icon(Icons.bar_chart),
          tooltip: 'Heures du mois',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HoursRecapScreen()),
          ),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButton<String>(
            value: _employeeId,
            isExpanded: true,
            items: [
              for (final e in employees)
                DropdownMenuItem(value: e.id, child: Text(e.name)),
            ],
            onChanged: (value) => setState(() => _employeeId = value!),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: 'Semaine précédente',
                onPressed: () => _changeWeek(-1),
              ),
              Text(
                formatWeek(_weekStart),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Semaine suivante',
                onPressed: () => _changeWeek(1),
              ),
            ],
          ),
          _hoursCard(report),
          if (!hasRest) _restAlert(),
          for (var i = 0; i < 7; i++)
            _dayCard(
              DateTime(_weekStart.year, _weekStart.month, _weekStart.day + i),
              shifts,
            ),
        ],
      ),
    );
  }
}