import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/domain/models/summary.dart';
import 'package:bingo_mobile/ui/core/format.dart';
import 'package:bingo_mobile/ui/summary/view_models/summary_list.dart';
import 'package:bingo_mobile/ui/summary/widgets/add_summary_screen.dart';

class TodaySummaryCard extends ConsumerWidget {
  const TodaySummaryCard({
    super.key,
    required this.day,
    required this.locations,
  });

  final DateTime day;
  final List<String> locations;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (locations.isEmpty) return const SizedBox.shrink();

    final summaries = ref.watch(summaryListProvider);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Bilan du jour',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          for (final location in locations)
            _tile(context, location, summaries, day),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    String location,
    List<Summary> summaries,
    DateTime day,
  ) {
    final existing = summaries
        .where((s) => s.location == location && isSameDay(s.date, day))
        .firstOrNull;

    if (existing != null) {
      return ListTile(
        leading: const Icon(Icons.check_circle, color: Color(0xFF2F7D6D)),
        title: Text(location),
        subtitle: const Text('Bilan fait · toucher pour modifier'),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddSummaryScreen(summary: existing),
          ),
        ),
      );
    }
    
    return ListTile(
      leading: const Icon(Icons.edit_note, color: Color(0xFFF1850E)),
      title: Text(location),
      subtitle: const Text('Bilan à faire'),
      trailing: TextButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddSummaryScreen(location: location),
          ),
        ),
        child: const Text('Remplir'),
      ),
    );
  }
}