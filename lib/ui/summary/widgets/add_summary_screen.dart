import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/summary.dart';
import 'package:bingo_mobile/ui/core/form_section.dart';
import 'package:bingo_mobile/ui/summary/view_models/summary_list.dart';

class AddSummaryScreen extends ConsumerStatefulWidget {
  const AddSummaryScreen({super.key, this.summary, this.location});

  final Summary? summary; // si fourni : on modifie ce bilan
  final String? location; // si fourni : lieu pré-rempli (nouveau bilan)

  @override
  ConsumerState<AddSummaryScreen> createState() => _AddSummaryScreenState();
}

class _AddSummaryScreenState extends ConsumerState<AddSummaryScreen> {
  String? _location;
  DateTime _date = DateTime.now();
  final List<Weather> _weather = [];
  final _closureReasonController = TextEditingController();
  final _teamController = TextEditingController();
  bool _exceptionalClosure = false;
  TimeOfDay? _openFrom;
  TimeOfDay? _openTo;
  final _detailsController = TextEditingController();
  int _rating = 0;
  bool _containerClosed = false;

  bool get _isEditing => widget.summary != null;

  @override
  void initState() {
    super.initState();
    final s = widget.summary;
    if (s != null) {
      // pre-filling the summary if it already exists
      _location = s.location;
      _date = s.date;
      _weather.addAll(s.weather);
      _teamController.text = s.team;
      _exceptionalClosure = s.exceptionalClosure;
      final from = s.openFrom;
      final to = s.openTo;
      if (from != null) _openFrom = TimeOfDay.fromDateTime(from);
      if (to != null) _openTo = TimeOfDay.fromDateTime(to);
      _closureReasonController.text = s.closureReason;
      _rating = s.rating;
      _detailsController.text = s.details;
      _containerClosed = s.containerClosed;
    } else {
      // place prefilling
      _location = widget.location;
    }
  }

  @override
  void dispose() {
    _teamController.dispose();
    _closureReasonController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2026),
      lastDate: DateTime(2100),
    );
    if (date == null || !mounted) return; // canceled or screen shut
    setState(() => _date = date);
  }

  Future<void> _pickTime({required bool start}) async {
    final time = await showTimePicker(
      context: context,
      initialTime:
          (start ? _openFrom : _openTo) ?? const TimeOfDay(hour: 8, minute: 0),
    );
    if (time == null || !mounted) return;
    setState(() {
      if (start) {
        _openFrom = time;
      } else {
        _openTo = time;
      }
    });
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

  Widget _weatherChoice(Weather w) {
    final selected = _weather.contains(w);

    return GestureDetector(
      onTap: () => setState(() {
        if (selected) {
          _weather.remove(w);
        } else {
          _weather.add(w);
        }
      }),
      child: SizedBox(
        width: 60,
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      selected ? const Color(0xFFF1850E) : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Text(w.emoji, style: const TextStyle(fontSize: 26)),
            ),
            const SizedBox(height: 4),
            Text(w.label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  DateTime? _at(TimeOfDay? time) {
    if (time == null) return null;
    return DateTime(_date.year, _date.month, _date.day, time.hour, time.minute);
  }

  void _save() {
    final messenger = ScaffoldMessenger.of(context);

    final location = _location;
    if (location == null) {
      messenger.showSnackBar(
        const SnackBar(
            content: Text('Choisis un lieu pour enregistrer le bilan.')),
      );
      return;
    }

    if (_exceptionalClosure && (_openFrom == null || _openTo == null)) {
      messenger.showSnackBar(
        const SnackBar(
            content: Text('Indique les heures d\'ouverture effective.')),
      );
      return;
    }

    final replaced = ref.read(summaryListProvider.notifier).save(
          Summary(
            location: location,
            date: _date,
            weather: [..._weather],
            team: _teamController.text.trim(),
            exceptionalClosure: _exceptionalClosure,
            openFrom: _exceptionalClosure ? _at(_openFrom) : null,
            openTo: _exceptionalClosure ? _at(_openTo) : null,
            closureReason: _exceptionalClosure
                ? _closureReasonController.text.trim()
                : '',
            rating: _rating,
            details: _detailsController.text.trim(),
            containerClosed: _containerClosed,
          ),
        );

    messenger.showSnackBar(
      SnackBar(
        content: Text(replaced
            ? 'Le bilan de ce lieu et de ce jour a été mis à jour.'
            : 'Bilan enregistré.'),
      ),
    );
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
        title: Text(_isEditing ? 'Modifier le bilan' : 'Nouveau bilan'),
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
                      for (final name in bilanLocations)
                        DropdownMenuItem(value: name, child: Text(name)),
                    ],
                    
                    onChanged: _isEditing
                        ? null
                        : (value) => setState(() => _location = value),
                  ),
                ),
              ),
            ),

            FormSection(
              title: 'Date',
              child: OutlinedButton.icon(
                onPressed: _isEditing ? null : _pickDate,
                icon: const Icon(Icons.calendar_today),
                label: Text('${_date.day}/${_date.month}/${_date.year}'),
              ),
            ),

            FormSection(
              title: 'Météo',
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6F8),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  spacing: 8,
                  runSpacing: 16,
                  children: [
                    for (final w in Weather.values) _weatherChoice(w),
                  ],
                ),
              ),
            ),

            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: const Color(0xFFF1850E),
              title: const Text('Fermeture exceptionnelle ou anticipée'),
              value: _exceptionalClosure,
              onChanged: (value) =>
                  setState(() => _exceptionalClosure = value ?? false),
            ),

            if (_exceptionalClosure) ...[
              FormSection(
                title: 'Heures d\'ouverture effective',
                child: Row(
                  children: [
                    _timeButton(
                        'Début', _openFrom, () => _pickTime(start: true)),
                    const SizedBox(width: 12),
                    _timeButton('Fin', _openTo, () => _pickTime(start: false)),
                  ],
                ),
              ),

              FormSection(
                title: 'Explications de la fermeture',
                child: TextField(
                  controller: _closureReasonController,
                  minLines: 3,
                  maxLines: 5,
                  decoration:
                      roundedField('Pourquoi le container a-t-il fermé ?'),
                ),
              ),
            ],

            FormSection(
              title: 'Appréciation de la journée',
              child: Row(
                children: [
                  for (var i = 0; i < 5; i++)
                    IconButton(
                      iconSize: 36,
                      color: const Color(0xFFF1850E),
                      icon: Icon(i < _rating ? Icons.star : Icons.star_border),
                      onPressed: () => setState(() {
                        // toucher à nouveau la même étoile remet à zéro
                        _rating = (_rating == i + 1) ? 0 : i + 1;
                      }),
                    ),
                ],
              ),
            ),

            FormSection(
              title: 'Détail de la journée',
              child: TextField(
                controller: _detailsController,
                minLines: 4,
                maxLines: 8,
                decoration: roundedField('Raconte ta journée'),
              ),
            ),

            FormSection(
            title: 'En interne',
            child: TextField(
              controller: _teamController,
              decoration: roundedField('Communique toutes les informations utiles'),
            ),
          ),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('As-tu bien fermé le container ?'),
              value: _containerClosed,
              activeTrackColor: const Color(0xFFF1850E),
              activeThumbColor: Colors.white,
              onChanged: (value) => setState(() => _containerClosed = value),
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
                  _isEditing ? 'Mettre à jour le bilan' : 'Enregistrer le bilan',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}