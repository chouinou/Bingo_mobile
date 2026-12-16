import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/absence.dart';

class AbsenceList extends Notifier<List<Absence>> {
  @override
  List<Absence> build() {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
    final wednesday = DateTime(monday.year, monday.month, monday.day + 2);
    // for test purpose
    return [
      Absence(
        id: 'a1',
        employeeId: 'mathieu',
        startDate: wednesday,
        endDate: wednesday,
        type: AbsenceType.leave,
        createdBy: 'mathieu',
      ),
    ];
  }

  void add(Absence absence) {
    state = [...state, absence];
  }

  void remove(String id) {
    state = state.where((a) => a.id != id).toList();
  }

  void update(Absence newAbsence) {
    state = [
      for (final a in state)
        if (a.id == newAbsence.id) newAbsence else a,
    ];
  }
}

final absenceListProvider =
    NotifierProvider<AbsenceList, List<Absence>>(AbsenceList.new);