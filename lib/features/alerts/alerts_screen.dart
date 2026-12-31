import 'package:material_ui/material_ui.dart';

/// Real-time safety and utility alerts screen.
class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_active_outlined, size: 48),
          SizedBox(height: 12),
          Text('Community Alerts'),
        ],
      ),
    );
  }
}
