enum EstadoCita { pendiente, confirmada, rechazada, cancelada }

class Cita {
  final String id;
  final String clienteId;
  final String clienteNombre;
  final String negocioId;
  final String negocioNombre;
  final String servicioNombre;
  final int duracionMin;
  final double precio;
  final DateTime inicio;
  final DateTime fin;
  final EstadoCita estado;

  const Cita({
    required this.id,
    required this.clienteId,
    required this.clienteNombre,
    required this.negocioId,
    required this.negocioNombre,
    required this.servicioNombre,
    required this.duracionMin,
    required this.precio,
    required this.inicio,
    required this.fin,
    this.estado = EstadoCita.pendiente,
  });

  bool seEmpalmaCon(DateTime otroInicio, DateTime otroFin) {
    return inicio.isBefore(otroFin) && fin.isAfter(otroInicio);
  }

  Cita copyWith({EstadoCita? estado}) {
    return Cita(
      id: id,
      clienteId: clienteId,
      clienteNombre: clienteNombre,
      negocioId: negocioId,
      negocioNombre: negocioNombre,
      servicioNombre: servicioNombre,
      duracionMin: duracionMin,
      precio: precio,
      inicio: inicio,
      fin: fin,
      estado: estado ?? this.estado,
    );
  }
}
