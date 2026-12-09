import '../entities/cita.dart';
import '../entities/negocio.dart';
import '../repositories/cita_repository.dart';

class CalcularDisponibilidad {
  final CitaRepository _citaRepo;
  CalcularDisponibilidad(this._citaRepo);

  Future<List<DateTime>> call({
    required Negocio negocio,
    required DateTime dia,
    required int duracionMin,
    DateTime? ahora,
  }) async {
    final ocupadas = await _citaRepo.obtenerPorNegocioYFecha(negocio.id, dia);
    return generarHorarios(
      dia: dia,
      horario: negocio.horario,
      duracionMin: duracionMin,
      ocupadas: ocupadas,
      ahora: ahora ?? DateTime.now(),
    );
  }

  static List<DateTime> generarHorarios({
    required DateTime dia,
    required HorarioNegocio horario,
    required int duracionMin,
    required List<Cita> ocupadas,
    required DateTime ahora,
    int pasoMin = 30,
  }) {
    if (!horario.diasLaborales.contains(dia.weekday)) return [];

    final activas = ocupadas
        .where((c) => c.estado != EstadoCita.cancelada && c.estado != EstadoCita.rechazada)
        .toList();

    final base = DateTime(dia.year, dia.month, dia.day);
    final libres = <DateTime>[];

    for (var m = horario.aperturaMin; m + duracionMin <= horario.cierreMin; m += pasoMin) {
      final inicio = base.add(Duration(minutes: m));
      final fin = inicio.add(Duration(minutes: duracionMin));

      if (!inicio.isAfter(ahora)) continue;

      final dIni = horario.descansoInicioMin;
      final dFin = horario.descansoFinMin;
      if (dIni != null && dFin != null) {
        if (m < dFin && m + duracionMin > dIni) continue;
      }

      if (activas.any((c) => c.seEmpalmaCon(inicio, fin))) continue;

      libres.add(inicio);
    }
    return libres;
  }
}
