import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/task.dart';

class ProjectList extends Notifier<List<String>> {
  @override
  List<String> build() => ['Administratif', 'Déplacement', defaultProject,];

  void add(String name) {
    final clean = name.trim();
    if (clean.isEmpty || state.contains(clean)) return; // empty or twice the same
    state = [...state, clean];
  }

  void remove(String name) {
    state = state.where((p) => p != name).toList();
  }
}

final projectListProvider =
    NotifierProvider<ProjectList, List<String>>(ProjectList.new);