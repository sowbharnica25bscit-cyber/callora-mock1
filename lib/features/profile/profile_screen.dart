import 'package:material_ui/material_ui.dart';

/// Member profile and role overview screen.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person_outline, size: 48),
          SizedBox(height: 12),
          Text('Member Profile'),
        ],
      ),
    );
  }
}
