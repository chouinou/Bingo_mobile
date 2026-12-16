import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/planning_event.dart';

// Event rules :
// If no participant, events concerns everyone
// If at least one participant, it only appears on the schedule of the participants
// Events don't count in worked hours

class EventList extends Notifier<List<PlanningEvent>> {
  @override
  List<PlanningEvent> build() {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));

    DateTime at(int dayOffset, int hour, [int minute = 0]) {
      return DateTime(
          monday.year, monday.month, monday.day + dayOffset, hour, minute);
    }

    return [
      PlanningEvent(
        id: 'e1',
        title: 'Réunion d\'équipe',
        start: at(3, 14),
        end: at(3, 15, 30),
        createdBy: 'oriane',
      ),

      PlanningEvent(
        id: 'e2',
        title: 'Formation premiers secours',
        description: 'Salle polyvalente',
        start: at(4, 9),
        end: at(4, 12),
        participantIds: ['oriane', 'mathieu'],
        createdBy: 'matthieu',
      ),
    ];
  }

  void add(PlanningEvent event) {
    state = [...state, event];
  }

  void remove(String id) {
    state = state.where((e) => e.id != id).toList();
  }

  void update(PlanningEvent newEvent) {
    state = [
      for (final e in state)
        if (e.id == newEvent.id) newEvent else e,
    ];
  }
}

final eventListProvider =
    NotifierProvider<EventList, List<PlanningEvent>>(EventList.new);