import '../../data/datasources/datos_demo.dart';
import '../../data/repositories/auth_repository_local.dart';
import '../../data/repositories/cita_repository_local.dart';
import '../../data/repositories/negocio_repository_local.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/cita_repository.dart';
import '../../domain/repositories/negocio_repository.dart';
import '../../domain/usecases/agendar_cita.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../domain/usecases/calcular_disponibilidad.dart';
import 'session_manager.dart';

class ServiceLocator {
  ServiceLocator._();
  static final ServiceLocator instance = ServiceLocator._();

  bool _listo = false;
  late SessionManager session;
  late AuthRepository authRepository;
  late NegocioRepository negocioRepository;
  late CitaRepository citaRepository;
  late IniciarSesion iniciarSesion;
  late RegistrarUsuario registrarUsuario;
  late RecuperarPassword recuperarPassword;
  late CalcularDisponibilidad calcularDisponibilidad;
  late AgendarCita agendarCita;

  void setup() {
    if (_listo) return;
    session = SessionManager();
    authRepository = AuthRepositoryLocal();
    negocioRepository = NegocioRepositoryLocal();
    citaRepository = CitaRepositoryLocal(iniciales: DatosDemo.citasIniciales());
    iniciarSesion = IniciarSesion(authRepository);
    registrarUsuario = RegistrarUsuario(authRepository);
    recuperarPassword = RecuperarPassword(authRepository);
    calcularDisponibilidad = CalcularDisponibilidad(citaRepository);
    agendarCita = AgendarCita(citaRepository);
    _listo = true;
  }
}

ServiceLocator get sl => ServiceLocator.instance;
