class Servicio {
  final String id;
  final String nombre;
  final String descripcion;
  final int duracionMin;
  final double precio;

  const Servicio({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.duracionMin,
    required this.precio,
  });
}

class HorarioNegocio {
  final List<int> diasLaborales; // 1=Lun .. 7=Dom
  final int aperturaMin; // ej. 9*60 = 540
  final int cierreMin;   // ej. 19*60 = 1140
  final int? descansoInicioMin;
  final int? descansoFinMin;

  const HorarioNegocio({
    required this.diasLaborales,
    required this.aperturaMin,
    required this.cierreMin,
    this.descansoInicioMin,
    this.descansoFinMin,
  });
}

class Negocio {
  final String id;
  final String nombre;
  final String tipo;
  final String direccion;
  final double calificacion;
  final String horarioTexto;
  final HorarioNegocio horario;
  final List<Servicio> servicios;

  const Negocio({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.direccion,
    required this.calificacion,
    required this.horarioTexto,
    required this.horario,
    required this.servicios,
  });
}
