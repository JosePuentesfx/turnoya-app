import 'package:flutter_test/flutter_test.dart';
import 'package:turnoya/data/datasources/datos_demo.dart';
import 'package:turnoya/data/repositories/cita_repository_local.dart';
import 'package:turnoya/domain/entities/usuario.dart';
import 'package:turnoya/domain/repositories/cita_repository.dart';
import 'package:turnoya/domain/usecases/agendar_cita.dart';

void main() {
  test('Agendar cita y evitar empalmes (HU05)', () async {
    final repo = CitaRepositoryLocal();
    final agendar = AgendarCita(repo);
    const cliente = Usuario(id: 'c1', nombre: 'Test', correo: 't@t.com', perfil: TipoPerfil.cliente);
    final negocio = DatosDemo.negocios.first;
    final servicio = negocio.servicios.first;
    final fecha = DateTime(2026, 12, 12, 11, 0);

    final creada = await agendar(cliente: cliente, negocio: negocio, servicio: servicio, inicio: fecha);
    expect(creada.fin, DateTime(2026, 12, 12, 11, 30));

    expect(
      () => agendar(cliente: cliente, negocio: negocio, servicio: servicio, inicio: fecha),
      throwsA(isA<HorarioNoDisponibleException>()),
    );
  });
}
