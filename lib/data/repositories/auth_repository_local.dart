import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';

class _RegistroUsuario {
  final Usuario usuario;
  final String password;
  _RegistroUsuario(this.usuario, this.password);
}

class AuthRepositoryLocal implements AuthRepository {
  final Map<String, _RegistroUsuario> _usuarios = {
    'cliente@turnoya.com': _RegistroUsuario(
      const Usuario(
        id: 'cli_1',
        nombre: 'Cliente Demo',
        correo: 'cliente@turnoya.com',
        perfil: TipoPerfil.cliente,
      ),
      'Turno2026',
    ),
    'negocio@turnoya.com': _RegistroUsuario(
      const Usuario(
        id: 'neg_owner_1',
        nombre: 'Barbería El Patrón',
        correo: 'negocio@turnoya.com',
        perfil: TipoPerfil.negocio,
        negocioId: 'neg_1',
      ),
      'Turno2026',
    ),
  };

  @override
  Future<Usuario> iniciarSesion(String correo, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final reg = _usuarios[correo];
    if (reg == null || reg.password != password) {
      throw const AuthException('Correo o contraseña incorrectos.');
    }
    return reg.usuario;
  }

  @override
  Future<Usuario> registrar({
    required String nombre,
    required String correo,
    required String password,
    required TipoPerfil perfil,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (_usuarios.containsKey(correo)) {
      throw const AuthException('Ya existe una cuenta con ese correo');
    }
    final nuevo = Usuario(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      nombre: nombre,
      correo: correo,
      perfil: perfil,
      negocioId: perfil == TipoPerfil.negocio ? 'neg_1' : null,
    );
    _usuarios[correo] = _RegistroUsuario(nuevo, password);
    return nuevo;
  }

  @override
  Future<void> recuperarPassword(String correo) async {
    await Future.delayed(const Duration(milliseconds: 250));
  }
}
