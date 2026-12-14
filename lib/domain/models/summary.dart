enum Weather {
  sun('☀️', 'Soleil'),
  cloud('⛅', 'Nuageux'),
  rain('🌧️', 'Pluie'),
  wind('💨', 'Vent'),
  snow('❄️', 'Neige'),
  hot('🥵', 'Chaud'),
  cold('🥶', 'Froid');

  const Weather(this.emoji, this.label);
  final String emoji;
  final String label;
}
const bilanLocations = ['Place Séverine', 'Place Général Leclerc', 'Autre'];

class Summary{
  Summary({
    required this.location,
    required this.date,
    this.weather = const [],
    this.openFrom, // starting hour
    this.openTo, // ending hour
    this.containerState = '',
    this.exceptionalClosure = false,
    this.closureReason = '',
    this.rating = 0,
    this.details = '',
    this.containerClosed = false,
  });

  final String location;
  final DateTime date ; 
  final List<Weather> weather ;
  final DateTime? openFrom ;
  final DateTime? openTo ;
  final String containerState ;
  final bool exceptionalClosure ;
  final String closureReason ;
  final int rating ;
  final String details ;
  final bool containerClosed ;

  String get key => '$location-${date.year}-${date.month}-${date.day}';
}