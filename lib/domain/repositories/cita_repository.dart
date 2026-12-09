import '../entities/cita.dart';

class HorarioNoDisponibleException implements Exception {
  final String mensaje;
  const HorarioNoDisponibleException([
    this.mensaje = 'Este horario acaba de ser ocupado por otro cliente.',
  ]);
}

abstract class CitaRepository {
  Future<List<Cita>> obtenerPorNegocioYFecha(String negocioId, DateTime fecha);
  Future<List<Cita>> obtenerPorNegocio(String negocioId);
  Future<List<Cita>> obtenerPorCliente(String clienteId);
  Future<Cita> crear(Cita cita);
  Future<Cita> actualizarEstado(String citaId, EstadoCita nuevoEstado);
}
