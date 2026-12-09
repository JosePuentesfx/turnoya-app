import 'package:flutter/material.dart';
import '../../domain/entities/negocio.dart';
import '../../presentation/screens/agenda_negocio_screen.dart';
import '../../presentation/screens/agendar_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/login_screen.dart';
import '../../presentation/screens/mis_citas_screen.dart';
import '../../presentation/screens/negocio_detalle_screen.dart';
import '../../presentation/screens/registro_screen.dart';

class AgendarArgs {
  final Negocio negocio;
  final Servicio servicio;
  AgendarArgs({required this.negocio, required this.servicio});
}

class AppRoutes {
  static const String login = '/login';
  static const String registro = '/registro';
  static const String home = '/home';
  static const String negocio = '/negocio';
  static const String agendar = '/agendar';
  static const String misCitas = '/mis-citas';
  static const String agendaNegocio = '/agenda-negocio';

  static Route<dynamic> generar(RouteSettings settings) {
    Widget pantalla;
    switch (settings.name) {
      case registro:
        pantalla = const RegistroScreen();
        break;
      case home:
        pantalla = const HomeScreen();
        break;
      case negocio:
        pantalla = NegocioDetalleScreen(negocio: settings.arguments as Negocio);
        break;
      case agendar:
        final args = settings.arguments as AgendarArgs;
        pantalla = AgendarScreen(negocio: args.negocio, servicio: args.servicio);
        break;
      case misCitas:
        pantalla = const MisCitasScreen();
        break;
      case agendaNegocio:
        pantalla = const AgendaNegocioScreen();
        break;
      case login:
      default:
        pantalla = const LoginScreen();
    }
    return MaterialPageRoute(builder: (_) => pantalla, settings: settings);
  }
}
