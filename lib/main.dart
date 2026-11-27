import 'package:material_ui/material_ui.dart';
import 'package:restaurante_dora/core/theme/app_theme.dart';
import 'package:restaurante_dora/features/auth/screens/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: SplashScreen(),
    );
  }
}
