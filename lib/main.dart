import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_theme.dart';
import 'package:rm_field_portal/screens/login_screen.dart';

void main() {
  runApp(const RmFieldPortalApp());
}

/// Root widget for the RM Field Portal Stage 1 mobile application.
class RmFieldPortalApp extends StatelessWidget {
  const RmFieldPortalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RM Field Portal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
