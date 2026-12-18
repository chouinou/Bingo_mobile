import 'package:bingo_mobile/ui/login/widgets/login.dart';
import 'package:bingo_mobile/ui/summary/widgets/summary_list_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/ui/todo/widgets/todo_list_screen.dart';
import 'package:bingo_mobile/ui/counter/view/counter.dart';
import 'package:flutter/foundation.dart';
void main() {
  runApp(ProviderScope(child: const MyApp()));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bingo Mobile',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        brightness: Brightness.light,
      ),
      home: _getHomeScreen(),

      routes: {
        '/To_dos': (context) => const TodoListScreen(),
        '/Bilan': (context) => const SummaryListScreen(),
        '/Counter': (context) => const Counter(),
      },
    );
  }
  Widget _getHomeScreen() {
   try{
     if (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.android) {
       return const Registration();
     }
     else{
       return Registration();
     }
   }catch(e){
     //Utile en cas d'erreur d'internet ou autre erreur pour afficher une page érreur 404 par exemple
     debugPrint('Platform check failed: $e');
     return const Registration();
   }
  }
}
