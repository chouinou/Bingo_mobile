import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/absence.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/ui/core/current_user.dart';
import 'package:bingo_mobile/ui/core/form_section.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/schedule/view_models/absence_list.dart';
import 'package:bingo_mobile/domain/services/planning_rules.dart';
import 'package:bingo_mobile/ui/schedule/view_models/shift_list.dart';

class AddAbsenceScreen extends ConsumerStatefulWidget {
  const AddAbsenceScreen({super.key, this.absence});

  final Absence? absence;

  @override
  ConsumerState<AddAbsenceScreen> createState() => _AddAbsenceScreenState();
}

class _AddAbsenceScreenState extends ConsumerState<AddAbsenceScreen> {
  late String _employeeId = ref.read(currentEmployeeIdProvider);
  AbsenceType _type = AbsenceType.leave;
  DateTime _startDate = _today();
  DateTime _endDate = _today();

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void initState() {
    super.initState();
    final absence = widget.absence;
    if (absence != null) {
      _employeeId = absence.employeeId;
      _type = absence.type;
      _startDate = absence.startDate;
      _endDate = absence.endDate;
    }
  }

  Future<void> _pickRange() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
    );
    if (range == null || !mounted) return;
    setState(() {
      _startDate = range.start;
      _endDate = range.end;
    });
  }

  void _save() {
    final messenger = ScaffoldMessenger.of(context);
    final isNew = widget.absence == null;

    final problem = checkAbsence(
      employeeId: _employeeId,
      startDate: _startDate,
      endDate: _endDate,
      shifts: ref.read(shiftListProvider),
      absences: ref.read(absenceListProvider),
      ignoreAbsenceId: widget.absence?.id,
    );
    if (problem != null) {
      messenger.showSnackBar(SnackBar(content: Text(problem)));
      return;
    }

    final newAbsence = Absence(
      id: widget.absence?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      employeeId: _employeeId,
      startDate: _startDate,
      endDate: _endDate,
      type: _type,
      createdBy: widget.absence?.createdBy ?? ref.read(currentEmployeeIdProvider),
    );

    final notifier = ref.read(absenceListProvider.notifier);
    if (isNew) {
      notifier.add(newAbsence);
    } else {
      notifier.update(newAbsence);
    }

    messenger.showSnackBar(
      SnackBar(content: Text(isNew ? 'Absence enregistrée.' : 'Absence modifiée.')),
    );
    Navigator.pop(context);
  }

  Future<void> _confirmDelete() async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer cette absence ?'),
        content: const Text('Cette action est définitive.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    ref.read(absenceListProvider.notifier).remove(widget.absence!.id);
    messenger.showSnackBar(const SnackBar(content: Text('Absence supprimée.')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.absence == null;
    final sameDay = _startDate == _endDate;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(isNew ? 'Nouvelle absence' : 'Modifier l\'absence'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FormSection(
              title: 'Salarié',
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _employeeId,
                    isExpanded: true,
                    items: [
                      for (final e in employees)
                        DropdownMenuItem(value: e.id, child: Text(e.name)),
                    ],
                    onChanged: (value) => setState(() => _employeeId = value!),
                  ),
                ),
              ),
            ),
            FormSection(
              title: 'Type d\'absence',
              child: Wrap(
                spacing: 8,
                children: [
                  for (final t in AbsenceType.values)
                    ChoiceChip(
                      label: Text(t.label),
                      selected: _type == t,
                      selectedColor: const Color(0xFFFBE3C8),
                      onSelected: (_) => setState(() => _type = t),
                    ),
                ],
              ),
            ),
            FormSection(
              title: 'Période',
              child: OutlinedButton.icon(
                onPressed: _pickRange,
                icon: const Icon(Icons.date_range),
                label: Text(
                  sameDay
                      ? formatDate(_startDate)
                      : 'Du ${formatDate(_startDate)} au ${formatDate(_endDate)}',
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF1850E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  isNew ? 'Enregistrer l\'absence' : 'Modifier l\'absence',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            if (!isNew) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _confirmDelete,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text('Supprimer l\'absence'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}