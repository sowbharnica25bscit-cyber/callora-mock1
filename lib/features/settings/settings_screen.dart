import 'package:material_ui/material_ui.dart';

/// Application settings and preferences screen.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.settings_outlined, size: 48),
            SizedBox(height: 12),
            Text('App Settings'),
          ],
        ),
      ),
    );
  }
}
