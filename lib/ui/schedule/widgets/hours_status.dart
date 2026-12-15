import 'package:material_ui/material_ui.dart';
import 'package:bingo_mobile/domain/services/hours_calculator.dart';
import 'package:bingo_mobile/ui/core/format.dart';

Color hoursColor(HoursStatus status) => switch(status) {
  HoursStatus.under => Colors.orange,
  HoursStatus.ok => Colors.green,
  HoursStatus.over => Colors.red,
};

String hoursMessage(HoursReport report) => switch(report.status) {
  HoursStatus.under => 'Il manque ${formatDuration(-report.difference)}',
  HoursStatus.ok => 'Heures conformes',
  HoursStatus.over => '${formatDuration(report.difference)} en trop',
}; 