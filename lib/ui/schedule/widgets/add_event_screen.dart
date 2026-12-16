import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/employee.dart';
import 'package:bingo_mobile/domain/models/planning_event.dart';
import 'package:bingo_mobile/ui/core/current_user.dart';
import 'package:bingo_mobile/ui/core/form_section.dart';
import 'package:bingo_mobile/ui/schedule/view_models/event_list.dart';

class AddEventScreen extends ConsumerStatefulWidget {
  const AddEventScreen({super.key, this.event});

  final PlanningEvent? event;

  @override
  ConsumerState<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends ConsumerState<AddEventScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime _date = DateTime.now();
  TimeOfDay? _start;
  TimeOfDay? _end;
  final List<String> _participantIds = [];

  @override
  void initState() {
    super.initState();
    final event = widget.event;
    if (event != null) {
      _titleController.text = event.title;
      _descriptionController.text = event.description;
      _date = event.start;
      _start = TimeOfDay.fromDateTime(event.start);
      _end = TimeOfDay.fromDateTime(event.end);
      _participantIds.addAll(event.participantIds);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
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

  DateTime _at(TimeOfDay time) {
    return DateTime(_date.year, _date.month, _date.day, time.hour, time.minute);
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
    final isNew = widget.event == null;

    final title = _titleController.text.trim();
    if (title.isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Donne un titre à l\'événement.')),
      );
      return;
    }

    final startTime = _start;
    final endTime = _end;
    if (startTime == null || endTime == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Indique les heures de début et de fin.')),
      );
      return;
    }

    final start = _at(startTime);
    final end = _at(endTime);
    if (!end.isAfter(start)) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('L\'heure de fin doit être après l\'heure de début.'),
        ),
      );
      return;
    }

    final newEvent = PlanningEvent(
      id: widget.event?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: _descriptionController.text.trim(),
      start: start,
      end: end,
      participantIds: [..._participantIds],
      createdBy: widget.event?.createdBy ?? ref.read(currentEmployeeIdProvider),
    );

    final notifier = ref.read(eventListProvider.notifier);
    if (isNew) {
      notifier.add(newEvent);
    } else {
      notifier.update(newEvent);
    }

    messenger.showSnackBar(
      SnackBar(
        content: Text(isNew ? 'Événement enregistré.' : 'Événement modifié.'),
      ),
    );
    Navigator.pop(context);
  }

  Future<void> _confirmDelete() async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer cet événement ?'),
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

    ref.read(eventListProvider.notifier).remove(widget.event!.id);
    messenger.showSnackBar(
      const SnackBar(content: Text('Événement supprimé.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.event == null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(isNew ? 'Nouvel événement' : 'Modifier l\'événement'),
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
              title: 'Titre',
              child: TextField(
                controller: _titleController,
                decoration: roundedField('Titre de l\'événement'),
              ),
            ),
            FormSection(
              title: 'Description',
              child: TextField(
                controller: _descriptionController,
                minLines: 3,
                maxLines: 5,
                decoration: roundedField('Détails (facultatif)'),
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
              title: 'Participants',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final e in employees)
                        FilterChip(
                          label: Text(e.name),
                          selected: _participantIds.contains(e.id),
                          onSelected: (checked) => setState(() {
                            if (checked) {
                              _participantIds.add(e.id);
                            } else {
                              _participantIds.remove(e.id);
                            }
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Sans sélection, l\'événement concerne tout le monde.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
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
                  isNew ? 'Enregistrer l\'événement' : 'Modifier l\'événement',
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
                  child: const Text('Supprimer l\'événement'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}