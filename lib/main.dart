import 'package:bingo_mobile/ui/login/widgets/login.dart';
import 'package:bingo_mobile/ui/schedule/widgets/schedule_screen.dart';
import 'package:bingo_mobile/ui/summary/widgets/summary_list_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/ui/todo/widgets/todo_list_screen.dart';
import 'package:bingo_mobile/ui/summary/widgets/summary_list_screen.dart';
import 'package:bingo_mobile/ui/schedule/widgets/calendar_screen.dart';
import 'package:bingo_mobile/ui/home/widgets/home_screen.dart';
void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bingo Mobile',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Registration(),
      routes: {
        '/Accueil': (context) => const HomeScreen(),
        '/Bilan': (context) => const SummaryListScreen(),
        '/Calendrier': (context) => const CalendarScreen(),
        '/Planning': (context) => const ScheduleScreen(),
        '/To_dos': (context) => const TodoListScreen(),
      },
    );
  }
}