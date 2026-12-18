import 'package:bingo_mobile/providers/screen_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bingo_mobile/providers/ColorsProviders.dart';
import 'package:bingo_mobile/ui/todo/widgets/add_task_screen.dart';
import 'package:bingo_mobile/ui/summary/widgets/add_summary_screen.dart';
import 'package:bingo_mobile/ui/core/shared/speed_dial.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppScaffold extends ConsumerWidget {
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
  Widget build(BuildContext context,WidgetRef ref) {
    final width = ref.watch(screenWidthProvider);
    //final height = ref.watch(screenHeightProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: actions,
        backgroundColor: ref.watch(primaryColor),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: ref.watch(primaryColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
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
                  Image.asset(ref.watch(IconsApp),fit: BoxFit.contain,width:width * 0.2,),
                ],
              )
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              selected: selectedIndex == 0,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/');
              },
            ),

            ListTile(
              leading: const Icon(Icons.add_box_outlined),
              title: const Text('Comptage'),
              selected: selectedIndex == 1,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Counter');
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
              title: const Text('Planning'),
              selected: selectedIndex == 3,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Planning');
              },
            ),

            ListTile(
              leading: const Icon(Icons.check_circle_outline_outlined),
              title: const Text('To-dos'),
              selected: selectedIndex == 4,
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
        ],
      ),
    );
  }
}
