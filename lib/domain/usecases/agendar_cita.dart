import '../entities/cita.dart';
import '../entities/negocio.dart';
import '../entities/usuario.dart';
import '../repositories/cita_repository.dart';

class AgendarCita {
  final CitaRepository _repo;
  AgendarCita(this._repo);

  Future<Cita> call({
    required Usuario cliente,
    required Negocio negocio,
    required Servicio servicio,
    required DateTime inicio,
  }) {
    final fin = inicio.add(Duration(minutes: servicio.duracionMin));
    final cita = Cita(
      id: 'cita_${DateTime.now().millisecondsSinceEpoch}',
      clienteId: cliente.id,
      clienteNombre: cliente.nombre,
      negocioId: negocio.id,
      negocioNombre: negocio.nombre,
      servicioNombre: servicio.nombre,
      duracionMin: servicio.duracionMin,
      precio: servicio.precio,
      inicio: inicio,
      fin: fin,
      estado: EstadoCita.pendiente,
    );
    return _repo.crear(cita);
  }
}
