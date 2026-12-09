import '../entities/usuario.dart';

class AuthException implements Exception {
  final String mensaje;
  const AuthException(this.mensaje);
}

abstract class AuthRepository {
  Future<Usuario> iniciarSesion(String correo, String password);
  Future<Usuario> registrar({
    required String nombre,
    required String correo,
    required String password,
    required TipoPerfil perfil,
  });
  Future<void> recuperarPassword(String correo);
}
