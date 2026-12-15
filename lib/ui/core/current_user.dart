import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/employee.dart';

// temp : simulated user for test purpose
final currentEmployeeIdProvider =
    Provider<String>((ref) => employees.first.id);