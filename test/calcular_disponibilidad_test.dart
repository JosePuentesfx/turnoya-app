import 'package:flutter_test/flutter_test.dart';
import 'package:turnoya/domain/entities/cita.dart';
import 'package:turnoya/domain/entities/negocio.dart';
import 'package:turnoya/domain/usecases/calcular_disponibilidad.dart';

void main() {
  const horario = HorarioNegocio(
    diasLaborales: [1, 2, 3, 4, 5, 6],
    aperturaMin: 9 * 60,
    cierreMin: 12 * 60,
    descansoInicioMin: 10 * 60,
    descansoFinMin: 10 * 60 + 30,
  );

  test('Excluye dia no laboral (Domingo) y descanso (HU04)', () {
    final domingo = DateTime(2026, 12, 13);
    final libresDom = CalcularDisponibilidad.generarHorarios(
      dia: domingo,
      horario: horario,
      duracionMin: 30,
      ocupadas: [],
      ahora: DateTime(2026, 12, 8),
    );
    expect(libresDom, isEmpty);

    final sabado = DateTime(2026, 12, 12);
    final libresSab = CalcularDisponibilidad.generarHorarios(
      dia: sabado,
      horario: horario,
      duracionMin: 30,
      ocupadas: [],
      ahora: DateTime(2026, 12, 8),
    );
    expect(libresSab.any((h) => h.hour == 10 && h.minute == 0), isFalse);
    expect(libresSab.any((h) => h.hour == 9 && h.minute == 0), isTrue);
  });
}
