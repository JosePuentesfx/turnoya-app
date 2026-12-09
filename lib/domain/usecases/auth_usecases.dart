import '../entities/usuario.dart';
import '../repositories/auth_repository.dart';

class IniciarSesion {
  final AuthRepository _repo;
  IniciarSesion(this._repo);

  Future<Usuario> call(String correo, String password) {
    return _repo.iniciarSesion(correo.trim().toLowerCase(), password);
  }
}

class RegistrarUsuario {
  final AuthRepository _repo;
  RegistrarUsuario(this._repo);

  Future<Usuario> call({
    required String nombre,
    required String correo,
    required String password,
    required TipoPerfil perfil,
  }) {
    return _repo.registrar(
      nombre: nombre.trim(),
      correo: correo.trim().toLowerCase(),
      password: password,
      perfil: perfil,
    );
  }
}

class RecuperarPassword {
  final AuthRepository _repo;
  RecuperarPassword(this._repo);

  Future<void> call(String correo) {
    return _repo.recuperarPassword(correo.trim().toLowerCase());
  }
}
