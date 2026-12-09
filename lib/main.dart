import 'package:flutter/material.dart';
import 'core/di/service_locator.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ServiceLocator.instance.setup();
  runApp(const TurnoYaApp());
}

class TurnoYaApp extends StatelessWidget {
  const TurnoYaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TurnoYa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.temaClaro,
      initialRoute: AppRoutes.login,
      onGenerateRoute: AppRoutes.generar,
    );
  }
}
