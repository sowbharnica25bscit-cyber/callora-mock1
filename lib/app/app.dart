import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';

/// Root widget for the Callora application.
class CalloraApp extends StatelessWidget {
  const CalloraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
      ),
      home: const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppConstants.appName,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 8),
              Text(AppConstants.appTagline),
            ],
          ),
        ),
      ),
    );
  }
}
