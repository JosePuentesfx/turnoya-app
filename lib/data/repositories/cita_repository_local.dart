import '../../domain/entities/cita.dart';
import '../../domain/repositories/cita_repository.dart';

class CitaRepositoryLocal implements CitaRepository {
  final List<Cita> _citas;

  CitaRepositoryLocal({List<Cita>? iniciales}) : _citas = List.of(iniciales ?? []);

  @override
  Future<List<Cita>> obtenerPorNegocioYFecha(String negocioId, DateTime fecha) async {
    return _citas.where((c) =>
        c.negocioId == negocioId &&
        c.inicio.year == fecha.year &&
        c.inicio.month == fecha.month &&
        c.inicio.day == fecha.day).toList();
  }

  @override
  Future<List<Cita>> obtenerPorNegocio(String negocioId) async {
    final res = _citas.where((c) => c.negocioId == negocioId).toList();
    res.sort((a, b) => a.inicio.compareTo(b.inicio));
    return res;
  }

  @override
  Future<List<Cita>> obtenerPorCliente(String clienteId) async {
    final res = _citas.where((c) => c.clienteId == clienteId).toList();
    res.sort((a, b) => b.inicio.compareTo(a.inicio));
    return res;
  }

  @override
  Future<Cita> crear(Cita cita) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final hayEmpalme = _citas.any((c) =>
        c.negocioId == cita.negocioId &&
        c.estado != EstadoCita.cancelada &&
        c.estado != EstadoCita.rechazada &&
        c.seEmpalmaCon(cita.inicio, cita.fin));
    if (hayEmpalme) {
      throw const HorarioNoDisponibleException();
    }
    _citas.add(cita);
    return cita;
  }

  @override
  Future<Cita> actualizarEstado(String citaId, EstadoCita nuevoEstado) async {
    final idx = _citas.indexWhere((c) => c.id == citaId);
    if (idx == -1) throw Exception('Cita no encontrada');
    final actualizada = _citas[idx].copyWith(estado: nuevoEstado);
    _citas[idx] = actualizada;
    return actualizada;
  }
}
