import 'package:flutter_test/flutter_test.dart';
import 'package:turnoya/core/utils/validators.dart';
import 'package:turnoya/data/repositories/auth_repository_local.dart';
import 'package:turnoya/domain/entities/usuario.dart';
import 'package:turnoya/domain/repositories/auth_repository.dart';

void main() {
  test('Validadores de correo y password (HU01 / HU02)', () {
    expect(Validators.correo('invalido'), isNotNull);
    expect(Validators.correo('cliente@turnoya.com'), isNull);
    expect(Validators.password('123'), isNotNull);
    expect(Validators.password('Turno2026'), isNull);
  });

  test('Login correcto, error generico y registro de perfil Negocio', () async {
    final repo = AuthRepositoryLocal();
    final u = await repo.iniciarSesion('cliente@turnoya.com', 'Turno2026');
    expect(u.perfil, TipoPerfil.cliente);

    expect(() => repo.iniciarSesion('cliente@turnoya.com', 'mal'), throwsA(isA<AuthException>()));

    final neg = await repo.registrar(
      nombre: 'Estetica Nueva',
      correo: 'nueva@estetica.com',
      password: 'Password1',
      perfil: TipoPerfil.negocio,
    );
    expect(neg.perfil, TipoPerfil.negocio);
  });

  test('Rechaza correo ya registrado (HU01 CA4)', () async {
    final repo = AuthRepositoryLocal();
    expect(
      () => repo.registrar(
        nombre: 'Duplicado',
        correo: 'cliente@turnoya.com',
        password: 'Password1',
        perfil: TipoPerfil.cliente,
      ),
      throwsA(isA<AuthException>()),
    );
  });
}
