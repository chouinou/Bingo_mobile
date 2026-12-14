import 'package:material_ui/material_ui.dart';
import 'package:bingo_mobile/ui/todo/widgets/add_task_screen.dart';

class TaskTemplateScreen extends StatelessWidget {
  const TaskTemplateScreen({super.key});

  Widget _template(
      BuildContext context, String title, IconData icon, Color color) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color,
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => AddTaskScreen(initialTitle: title),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modèles de tâches')),
      body: ListView(
        children: [
          const ListTile(title: Text('Test')),
          _template(context, "Boire de l'eau", Icons.local_drink, Colors.blue),
          _template(context, 'Se coucher tôt', Icons.bedtime, Colors.deepOrange),
          const ListTile(title: Text('Test2')),
          _template(context, "Youpi", Icons.local_drink, Colors.blue),
          _template(context, 'SQD', Icons.bedtime, Colors.deepOrange),
        ],
      ),
    );
  }
}