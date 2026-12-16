const _weekdays = [
  'Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi', 'Dimanche',
];
const _months = [
  'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
  'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
];

String weekdayName(DateTime d) => _weekdays[d.weekday - 1];

String formatDay(DateTime d) => '${d.day} ${_months[d.month - 1]}';

String formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';

String formatHour(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

String formatDuration(Duration d) {
  final minutes = d.inMinutes.remainder(60);
  return '${d.inHours} h ${minutes.toString().padLeft(2, '0')}';
}

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

String formatWeek(DateTime monday) {
  final sunday = DateTime(monday.year, monday.month, monday.day + 6);
  return '${formatDay(monday)} – ${formatDay(sunday)} ${sunday.year}';
}

String formatMonth(DateTime d) => '${_months[d.month - 1]} ${d.year}';