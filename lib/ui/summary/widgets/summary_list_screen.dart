
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bingo_mobile/domain/models/summary.dart';
import 'package:bingo_mobile/ui/summary/view_models/summary_list.dart';
import 'package:bingo_mobile/ui/summary/widgets/add_summary_screen.dart';
import 'package:bingo_mobile/ui/core/shared/app_scaffold.dart';

class SummaryListScreen extends ConsumerWidget {
  const SummaryListScreen({super.key});

    Widget _summaryTile(
      BuildContext context,
      Summary summary,
      WidgetRef ref,
    ) {
      return Dismissible(
        key: ObjectKey(summary),
        background: Container(
          color: Colors.red,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(
            Icons.delete,
            color: Colors.white,
          ),
        ),
        onDismissed: (_) {
          ref.read(summaryListProvider.notifier).remove(summary);
        },
        child: ListTile(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddSummaryScreen(summary: summary),
            ),
          ),
          leading: const Icon(
            Icons.assignment_turned_in_outlined,
            color: Colors.orange,
          ),
          title: Text(
            'Bilan du ${summary.date.day}/${summary.date.month}/${summary.date.year}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(summary.location),
          trailing: IconButton(
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.red,
            ),
            tooltip: 'Supprimer le bilan',
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Supprimer le bilan ?'),
                  content: const Text(
                    'Veux-tu vraiment supprimer ce bilan ?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Annuler'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text(
                        'Supprimer',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );

              if (confirmed == true) {
                ref.read(summaryListProvider.notifier).remove(summary);
              }
            },
          ),
        ),
      );
    }

    Future<void> _deleteSummary(
      BuildContext context,
      Summary summary,
      WidgetRef ref,
    ) async {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Supprimer le bilan ?'),
          content: const Text(
            'Cette action est irréversible. '
            'Veux-tu vraiment supprimer ce bilan ?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Supprimer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      );

      if (confirmed == true) {
        ref.read(summaryListProvider.notifier).remove(summary);
      }
    }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaries = ref.watch(summaryListProvider);

    return AppScaffold(
      title: 'Tous les bilans',
      selectedIndex: 2,
      body: summaries.isEmpty
          ? const Center(
              child: Text('Aucun bilan enregistré pour le moment.'),
            )
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                for (final summary in summaries)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: _summaryTile(context, summary, ref),
                  ),
              ],
            ),
    );
  }
}
