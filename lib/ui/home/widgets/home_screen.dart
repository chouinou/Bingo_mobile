import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/ui/core/app_scaffold.dart';
import 'package:bingo_mobile/ui/core/current_user.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/schedule/view_models/absence_list.dart';
import 'package:bingo_mobile/ui/schedule/view_models/event_list.dart';
import 'package:bingo_mobile/ui/schedule/view_models/shift_list.dart';
import 'package:bingo_mobile/ui/schedule/widgets/day_card.dart';
import 'package:bingo_mobile/ui/home/widgets/today_summary_card.dart';
import 'package:bingo_mobile/ui/home/widgets/my_tasks_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentEmployeeIdProvider);
    final today = DateTime.now();

    //View based on the connected employee
    final shifts =
        ref.watch(shiftListProvider).where((s) => s.employeeId == me).toList();
    final absences = ref
        .watch(absenceListProvider)
        .where((a) => a.employeeId == me)
        .toList();
    final events = ref
        .watch(eventListProvider)
        .where((e) => e.participantIds.isEmpty || e.participantIds.contains(me))
        .toList();
    final todayLocations = shifts
        .where((s) => isSameDay(s.start, today))
        .map((s) => s.location)
        .toSet()
        .toList();

    return AppScaffold(
      title: 'Accueil',
      selectedIndex: 0,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Text(
            'Bonjour ${employeeName(me)}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            '${weekdayName(today)} ${formatDay(today)}',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),

          DayCard(
            day: today,
            title: 'Ma journée',
            shifts: shifts,
            absences: absences,
            events: events,
          ),
          const SizedBox(height: 8),
          TodaySummaryCard(day: today, locations: todayLocations),

          const SizedBox(height: 8),
          MyTasksCard(memberName: employeeName(me), today: today),
        ],
      ),
    );
  }
}