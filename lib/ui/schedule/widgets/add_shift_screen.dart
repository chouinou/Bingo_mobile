import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/domain/models/shift.dart';
import 'package:bingo_mobile/ui/core/current_user.dart';
import 'package:bingo_mobile/ui/core/form_section.dart';
import 'package:bingo_mobile/ui/schedule/view_models/shift_list.dart';
import 'package:bingo_mobile/domain/services/planning_rules.dart';
import 'package:bingo_mobile/ui/schedule/view_models/absence_list.dart';

class AddShiftScreen extends ConsumerStatefulWidget {
  const AddShiftScreen({super.key, this.shift});

  final Shift? shift; 

  @override
  ConsumerState<AddShiftScreen> createState() => _AddShiftScreenState();
}

class _AddShiftScreenState extends ConsumerState<AddShiftScreen> {
  // by defaut, logged in employee
  late String _employeeId = ref.read(currentEmployeeIdProvider);
  DateTime _date = DateTime.now();
  TimeOfDay? _start;
  TimeOfDay? _end;
  final _breakController = TextEditingController();
  String? _location;

  @override
  void initState() {
    super.initState();
    final shift = widget.shift;
    if (shift != null) {
      _employeeId = shift.employeeId;
      _location = shift.location;
      _date = shift.start;
      _start = TimeOfDay.fromDateTime(shift.start);
      _end = TimeOfDay.fromDateTime(shift.end);
      _breakController.text = shift.breakMinutes.toString();
    }
  }

  @override
  void dispose() {
    _breakController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date == null || !mounted) return;
    setState(() => _date = date);
  }

  Future<void> _pickTime({required bool isStart}) async {
    final time = await showTimePicker(
      context: context,
      initialTime:
          (isStart ? _start : _end) ?? const TimeOfDay(hour: 9, minute: 0),
    );
    if (time == null || !mounted) return;
    setState(() {
      if (isStart) {
        _start = time;
      } else {
        _end = time;
      }
    });
  }

  DateTime? _at(TimeOfDay? time) {
    if (time == null) return null;

    return DateTime(
      _date.year,
      _date.month,
      _date.day,
      time.hour,
      time.minute,
    );
  }

  Widget _timeButton(String label, TimeOfDay? time, VoidCallback onPressed) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.access_time),
        label: Text(time == null ? label : time.format(context)),
      ),
    );
  }

  void _save() {
    final messenger = ScaffoldMessenger.of(context);

    final location = _location;
    if (location == null) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Choisis un lieu pour enregistrer le créneau.'),
        ),
      );
      return;
}

    if (_start == null || _end == null) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Indique les heures de début et de fin du créneau.'),
        ),
      );
      return;
    }

    final start = _at(_start)!;
    final end = _at(_end)!;

    if (!end.isAfter(start)) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('L\'heure de fin doit être après l\'heure de début.'),
        ),
      );
      return;
    }

    final breakMinutes = int.tryParse(_breakController.text.trim()) ?? 0;

    if (breakMinutes < 0) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('La pause ne peut pas être négative.'),
        ),
      );
      return;
    }

    if (Duration(minutes: breakMinutes) >= end.difference(start)) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('La pause doit être inférieure à la durée du créneau.'),
        ),
      );
      return;
    }

    final problem = checkShift(
      employeeId: _employeeId,
      start: start,
      end: end,
      shifts: ref.read(shiftListProvider),
      absences: ref.read(absenceListProvider),
      ignoreShiftId: widget.shift?.id,
    );
    if (problem != null) {
      messenger.showSnackBar(SnackBar(content: Text(problem)));
      return;
    }

    final newShift = Shift(
      id: widget.shift?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      employeeId: _employeeId,
      location: location,
      start: start,
      end: end,
      breakMinutes: breakMinutes,
      createdBy: widget.shift?.createdBy ?? ref.read(currentEmployeeIdProvider),
    );

    final notifier = ref.read(shiftListProvider.notifier);
      if (widget.shift == null) {
        notifier.add(newShift);
      } else {
        notifier.update(newShift);
      }

      messenger.showSnackBar(
        SnackBar(
          content: Text(
            widget.shift == null ? 'Créneau enregistré.' : 'Créneau modifié.',
          ),
        ),
      );

      Navigator.pop(context);
  }

  Future<void> _confirmDelete() async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer ce créneau ?'),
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

    ref.read(shiftListProvider.notifier).remove(widget.shift!.id);
    messenger.showSnackBar(const SnackBar(content: Text('Créneau supprimé.')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,
          title: Text(widget.shift == null ? 'Nouveau créneau' : 'Modifier le créneau'),       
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
              title: 'Lieu',
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _location,
                    hint: const Text('Choisir un lieu'),
                    isExpanded: true,
                    items: [
                      for (final name in shiftLocations)
                        DropdownMenuItem(
                          value: name,
                          child: Text(name),
                        ),
                    ],
                    onChanged: (value) => setState(() => _location = value),
                  ),
                ),
              ),
            ),
            FormSection(
              title: 'Date',
              child: OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today),
                label: Text('${_date.day}/${_date.month}/${_date.year}'),
              ),
            ),

            FormSection(
              title: 'Horaires',
              child: Row(
                children: [
                  _timeButton('Début', _start, () => _pickTime(isStart: true)),
                  const SizedBox(width: 12),
                  _timeButton('Fin', _end, () => _pickTime(isStart: false)),
                ],
              ),
            ),

            FormSection(
              title: 'Pause (en minutes)',
              child: TextField(
                controller: _breakController,
                keyboardType: TextInputType.number,
                decoration: roundedField('0'),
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
                  widget.shift == null
                      ? 'Enregistrer le créneau'
                      : 'Modifier le créneau',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            if (widget.shift != null) ...[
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
                  child: const Text('Supprimer le créneau'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}