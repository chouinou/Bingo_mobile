
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/shift.dart';

class ShiftList extends Notifier<List<Shift>> {
  @override
  List<Shift> build() {
    final now = DateTime.now();
    final monday = DateTime(
      now.year,
      now.month,
      now.day - (now.weekday - 1),
    );

    // Raccourci à partir du lundi
    DateTime at(int dayOffset, int hour, [int minute = 0]) {
      return DateTime(
        monday.year,
        monday.month,
        monday.day + dayOffset,
        hour,
        minute,
      );
    }

    // Données temporaires
    return [
      // Cette semaine
      Shift(
        id: 's1',
        employeeId: 'oriane',
        start: at(0, 9),
        end: at(0, 17),
        breakMinutes: 60,
        location: 'Place du Général Leclerc',
        createdBy: 'oriane',
      ),
      Shift(
        id: 's2',
        employeeId: 'oriane',
        start: at(1, 9),
        end: at(1, 17),
        breakMinutes: 60,
        location: 'Place Séverine',
        createdBy: 'oriane',
      ),
      Shift(
        id: 's3',
        employeeId: 'mathieu',
        start: at(0, 8),
        end: at(0, 12),
        location: 'Studio Lego',
        createdBy: 'mathieu',
      ),
      Shift(
        id: 's4',
        employeeId: 'matthieu',
        start: at(1, 8),
        end: at(1, 19),
        breakMinutes: 60,
        location: 'Little Vilette',
        createdBy: 'matthieu',
      ),

      // Semaine précédente
      Shift(
        id: 's5',
        employeeId: 'oriane',
        start: at(-7, 9),
        end: at(-7, 17),
        breakMinutes: 60,
        location: 'Musée de la Marine',
        createdBy: 'oriane',
      ),

      // Test des jours de repos consécutifs
      for (final d in [2, 3, 4, 6])
        Shift(
          id: 'test$d',
          employeeId: 'oriane',
          start: at(d, 9),
          end: at(d, 17),
          breakMinutes: 60,
          location: 'Bureau',
          createdBy: 'oriane',
        ),
    ];
  }

  void add(Shift shift) {
    state = [...state, shift];
  }

  void remove(String id) {
    state = state.where((s) => s.id != id).toList();
  }

  void update(Shift newShift) {
    state = [
      for (final s in state)
        if (s.id == newShift.id) newShift else s,
    ];
  }
}

final shiftListProvider =
    NotifierProvider<ShiftList, List<Shift>>(ShiftList.new);
