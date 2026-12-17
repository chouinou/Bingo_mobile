
import 'package:material_ui/material_ui.dart';

import 'package:bingo_mobile/ui/todo/widgets/add_task_screen.dart';
import 'package:bingo_mobile/ui/summary/widgets/add_summary_screen.dart';
import 'package:bingo_mobile/ui/core/speed_dial.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_shift_screen.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_absence_screen.dart';
import 'package:bingo_mobile/ui/schedule/widgets/add_event_screen.dart';

class AppScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final int selectedIndex;
  final List<Widget>? actions;

  const AppScaffold({
    super.key,
    required this.title,
    required this.body,
    this.selectedIndex = 0,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: actions,
        backgroundColor: const Color.fromARGB(255, 241, 133, 14),
        foregroundColor: Colors.white,
        elevation: 2,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.orange,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.account_circle,
                    size: 50,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Bingo !',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              selected: selectedIndex == 0,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Accueil');
              },
            ),

            ListTile(
              leading: const Icon(Icons.add_box_outlined),
              title: const Text('Comptage'),
              selected: selectedIndex == 1,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Comptage');
              },
            ),

            ListTile(
              leading: const Icon(Icons.assignment_turned_in_outlined),
              title: const Text('Bilan'),
              selected: selectedIndex == 2,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Bilan');
              },
            ),

            ListTile(
              leading: const Icon(Icons.calendar_month_outlined),
              title: const Text('Mon planning'),
              selected: selectedIndex == 3,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Planning');
              },
            ),
            ListTile(
              leading: const Icon(Icons.event_note_outlined),
              title: const Text('Calendrier général'),
              selected: selectedIndex == 4,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Calendrier');
              },
            ),
            ListTile(
              leading: const Icon(Icons.check_circle_outline_outlined),
              title: const Text('To-dos'),
              selected: selectedIndex == 5,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/To_dos');
              },
            ),
          ],
        ),
      ),

      body: body,

      floatingActionButton: SpeedDial(
        actions: [
          SpeedDialAction(
            icon: Icons.assignment_turned_in_outlined,
            label: 'Nouveau bilan',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddSummaryScreen(),
              ),
            ),
          ),

          SpeedDialAction(
            icon: Icons.check_circle_outline,
            label: 'Nouvelle tâche',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddTaskScreen(),
              ),
            ),
          ),

          SpeedDialAction(
            icon: Icons.schedule,
            label: 'Nouveau créneau',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddShiftScreen()),
            ),
          ),

          SpeedDialAction(
            icon: Icons.event_busy,
            label: 'Nouvelle absence',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddAbsenceScreen()),
            ),
          ),
          SpeedDialAction(
            icon: Icons.event,
            label: 'Nouvel événement',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddEventScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
