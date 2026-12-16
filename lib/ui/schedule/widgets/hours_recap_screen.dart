import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/domain/services/hours_calculator.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/schedule/view_models/absence_list.dart';
import 'package:bingo_mobile/ui/schedule/view_models/shift_list.dart';
import 'package:bingo_mobile/ui/schedule/widgets/hours_status.dart';

class HoursRecapScreen extends ConsumerStatefulWidget {
  const HoursRecapScreen({super.key});

  @override
  ConsumerState<HoursRecapScreen> createState() => _HoursRecapScreenState();
}

class _HoursRecapScreenState extends ConsumerState<HoursRecapScreen> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);

  void _changeMonth(int months) {
    setState(() => _month = DateTime(_month.year, _month.month + months));
  }

  Widget _employeeCard(Employee employee, HoursReport report) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              employee.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Réalisées : ${formatDuration(report.worked)}'),
            Text('Attendues : ${formatDuration(report.expected)}'),
            const SizedBox(height: 8),
            Text(
              hoursMessage(report),
              style: TextStyle(
                color: hoursColor(report.status),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shifts = ref.watch(shiftListProvider);
    final absences = ref.watch(absenceListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heures du mois'),
        backgroundColor: const Color(0xFFF1850E),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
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
          for (final e in employees)
            _employeeCard(
              e,
              computeMonthlyHours(
                employee: e,
                shifts: shifts,
                absences: absences,
                month: _month,
              ),
            ),
        ],
      ),
    );
  }
}