import 'package:material_ui/material_ui.dart';

/// Emergency contacts directory screen.
class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.contact_phone_outlined, size: 48),
          SizedBox(height: 12),
          Text('Emergency Contacts'),
        ],
      ),
    );
  }
}
