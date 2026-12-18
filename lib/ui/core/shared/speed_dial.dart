import 'package:material_ui/material_ui.dart';

// Une action = une icône, un texte, ce qui se passe au clic.
class SpeedDialAction {
  const SpeedDialAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
}

class SpeedDial extends StatefulWidget {
  const SpeedDial({super.key, required this.actions});

  final List<SpeedDialAction> actions;

  @override
  State<SpeedDial> createState() => _SpeedDialState();
}

class _SpeedDialState extends State<SpeedDial> {
  bool _open = false; // open or close state

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFF1850F);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_open)
          for (final action in widget.actions) ...[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Material(
                  elevation: 2,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    child: Text(action.label),
                  ),
                ),
                const SizedBox(width: 12),
                FloatingActionButton.small(
                  heroTag: null,
                  backgroundColor: Colors.white,
                  foregroundColor: orange,
                  onPressed: () {
                    setState(() => _open = false);
                    action.onPressed();
                  },
                  child: Icon(action.icon),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],

        FloatingActionButton(
          heroTag: null,
          backgroundColor: orange,
          foregroundColor: Colors.white,
          onPressed: () => setState(() => _open = !_open),
          child: AnimatedRotation(
            turns: _open ? 0.125 : 0,
            duration: const Duration(milliseconds: 200),
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}
