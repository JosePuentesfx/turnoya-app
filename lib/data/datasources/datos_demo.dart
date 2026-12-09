import '../../domain/entities/cita.dart';
import '../../domain/entities/negocio.dart';

class DatosDemo {
  static const List<Negocio> negocios = [
    Negocio(
      id: 'neg_1',
      nombre: 'Barbería El Patrón',
      tipo: 'Barbería',
      direccion: 'Av. Universidad 412, Centro',
      calificacion: 4.9,
      horarioTexto: 'Lun a Sáb • 09:00 - 19:00',
      horario: HorarioNegocio(
        diasLaborales: [1, 2, 3, 4, 5, 6],
        aperturaMin: 9 * 60,
        cierreMin: 19 * 60,
        descansoInicioMin: 14 * 60,
        descansoFinMin: 15 * 60,
      ),
      servicios: [
        Servicio(
          id: 'srv_1',
          nombre: 'Corte clásico',
          descripcion: 'Corte tradicional con máquina y tijera',
          duracionMin: 30,
          precio: 150.0,
        ),
        Servicio(
          id: 'srv_2',
          nombre: 'Corte + Barba',
          descripcion: 'Corte completo y perfilado de barba',
          duracionMin: 60,
          precio: 260.0,
        ),
        Servicio(
          id: 'srv_3',
          nombre: 'Afeitado clásico',
          descripcion: 'Toalla caliente y navaja tradicional',
          duracionMin: 30,
          precio: 130.0,
        ),
      ],
    ),
    Negocio(
      id: 'neg_2',
      nombre: 'Estética Aura',
      tipo: 'Estética',
      direccion: 'Blvd. Luis Donaldo Colosio 210',
      calificacion: 4.8,
      horarioTexto: 'Lun a Sáb • 09:00 - 19:00',
      horario: HorarioNegocio(
        diasLaborales: [1, 2, 3, 4, 5, 6],
        aperturaMin: 9 * 60,
        cierreMin: 19 * 60,
        descansoInicioMin: 14 * 60,
        descansoFinMin: 15 * 60,
      ),
      servicios: [
        Servicio(
          id: 'srv_4',
          nombre: 'Corte y peinado',
          descripcion: 'Estilizado profesional con secado',
          duracionMin: 45,
          precio: 220.0,
        ),
        Servicio(
          id: 'srv_5',
          nombre: 'Tratamiento capilar',
          descripcion: 'Hidratación profunda de keratina',
          duracionMin: 60,
          precio: 350.0,
        ),
      ],
    ),
    Negocio(
      id: 'neg_3',
      nombre: 'Salón Bella Vita',
      tipo: 'Salón de belleza',
      direccion: 'Calle Morelos 118, Zona Centro',
      calificacion: 4.7,
      horarioTexto: 'Lun a Sáb • 10:00 - 19:00',
      horario: HorarioNegocio(
        diasLaborales: [1, 2, 3, 4, 5, 6],
        aperturaMin: 10 * 60,
        cierreMin: 19 * 60,
      ),
      servicios: [
        Servicio(
          id: 'srv_6',
          nombre: 'Manicure Spa',
          descripcion: 'Limpieza, exfoliación y esmaltado',
          duracionMin: 45,
          precio: 180.0,
        ),
      ],
    ),
  ];

  static List<Cita> citasIniciales() {
    final manana = DateTime.now().add(const Duration(days: 1));
    final base = DateTime(manana.year, manana.month, manana.day);
    return [
      Cita(
        id: 'cita_demo_1',
        clienteId: 'cli_ext_1',
        clienteNombre: 'Carlos Mendoza',
        negocioId: 'neg_1',
        negocioNombre: 'Barbería El Patrón',
        servicioNombre: 'Corte + Barba',
        duracionMin: 60,
        precio: 260.0,
        inicio: base.add(const Duration(hours: 10)),
        fin: base.add(const Duration(hours: 11)),
        estado: EstadoCita.confirmada,
      ),
      Cita(
        id: 'cita_demo_2',
        clienteId: 'cli_1',
        clienteNombre: 'Cliente Demo',
        negocioId: 'neg_2',
        negocioNombre: 'Estética Aura',
        servicioNombre: 'Corte y peinado',
        duracionMin: 45,
        precio: 220.0,
        inicio: base.add(const Duration(hours: 16)),
        fin: base.add(const Duration(hours: 16, minutes: 45)),
        estado: EstadoCita.confirmada,
      ),
    ];
  }
}
