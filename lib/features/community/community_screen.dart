import 'package:material_ui/material_ui.dart';

/// Community management and announcements screen.
class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.groups_outlined, size: 48),
          SizedBox(height: 12),
          Text('Community & Announcements'),
        ],
      ),
    );
  }
}
