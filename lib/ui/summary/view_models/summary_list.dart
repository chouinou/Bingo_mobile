
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/summary.dart';

class SummaryList extends Notifier<List<Summary>> {
  @override
  List<Summary> build() => [];

  bool save(Summary summary) {
    final existed = state.any((s) => s.key == summary.key);

    state = [
      for (final s in state)
        if (s.key != summary.key) s,
      summary,
    ];

    return existed;
  }

  void remove(Summary summary) {
    state = [
      for (final s in state)
        if (s.key != summary.key) s,
    ];
  }
}

final summaryListProvider =
    NotifierProvider<SummaryList, List<Summary>>(SummaryList.new);
