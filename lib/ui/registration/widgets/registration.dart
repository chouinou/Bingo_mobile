import 'package:material_ui/material_ui.dart' ;
import 'package:bingo_mobile/ui/core/AppScaffold.dart' ;

class Registration extends StatelessWidget {
  const Registration({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: 'Accueil',
      selectedIndex: 0,
      body: Center(
        child: Text(
          'Bienvenue sur mon application !',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
