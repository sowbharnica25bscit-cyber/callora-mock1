import 'package:material_ui/material_ui.dart';

/// Main dashboard overview screen for Callora.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.dashboard_outlined, size: 48),
          SizedBox(height: 12),
          Text('Dashboard Overview'),
        ],
      ),
    );
  }
}
