import 'package:flutter/foundation.dart';
import '../../core/di/service_locator.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  bool _cargando = false;
  String? _error;

  bool get cargando => _cargando;
  String? get error => _error;

  Future<bool> iniciarSesion(String correo, String password) => _ejecutar(() async {
        final usuario = await sl.iniciarSesion(correo, password);
        sl.session.iniciar(usuario);
      });

  Future<bool> registrar({
    required String nombre,
    required String correo,
    required String password,
    required TipoPerfil perfil,
  }) =>
      _ejecutar(() async {
        final usuario = await sl.registrarUsuario(
          nombre: nombre,
          correo: correo,
          password: password,
          perfil: perfil,
        );
        sl.session.iniciar(usuario);
      });

  Future<bool> recuperar(String correo) => _ejecutar(() async {
        await sl.recuperarPassword(correo);
      });

  Future<bool> _ejecutar(Future<void> Function() accion) async {
    _cargando = true;
    _error = null;
    notifyListeners();
    try {
      await accion();
      return true;
    } on AuthException catch (e) {
      _error = e.mensaje;
      return false;
    } catch (_) {
      _error = 'No fue posible conectar. Intenta de nuevo.';
      return false;
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }
}
