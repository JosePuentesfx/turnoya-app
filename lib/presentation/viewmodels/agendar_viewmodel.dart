import 'package:flutter/foundation.dart';
import '../../core/di/service_locator.dart';
import '../../domain/entities/cita.dart';
import '../../domain/entities/negocio.dart';
import '../../domain/repositories/cita_repository.dart';

class AgendarViewModel extends ChangeNotifier {
  final Negocio negocio;
  final Servicio servicio;

  DateTime _fechaSeleccionada = DateTime.now();
  DateTime? _horarioSeleccionado;
  List<DateTime> _horariosLibres = [];
  bool _cargando = false;
  bool _guardando = false;
  String? _error;

  AgendarViewModel({required this.negocio, required this.servicio}) {
    cargarHorarios();
  }

  DateTime get fechaSeleccionada => _fechaSeleccionada;
  DateTime? get horarioSeleccionado => _horarioSeleccionado;
  List<DateTime> get horariosLibres => _horariosLibres;
  bool get cargando => _cargando;
  bool get guardando => _guardando;
  String? get error => _error;
  bool get esDiaLaboral => negocio.horario.diasLaborales.contains(_fechaSeleccionada.weekday);
  bool get puedeConfirmar => _horarioSeleccionado != null && !_guardando;

  Future<void> seleccionarFecha(DateTime fecha) async {
    _fechaSeleccionada = fecha;
    _horarioSeleccionado = null;
    _error = null;
    await cargarHorarios();
  }

  void seleccionarHorario(DateTime hora) {
    _horarioSeleccionado = hora;
    _error = null;
    notifyListeners();
  }

  Future<void> cargarHorarios() async {
    _cargando = true;
    notifyListeners();
    _horariosLibres = await sl.calcularDisponibilidad(
      negocio: negocio,
      dia: _fechaSeleccionada,
      duracionMin: servicio.duracionMin,
    );
    _cargando = false;
    notifyListeners();
  }

  Future<Cita?> confirmar() async {
    final cliente = sl.session.usuario;
    final inicio = _horarioSeleccionado;
    if (cliente == null || inicio == null) return null;

    _guardando = true;
    _error = null;
    notifyListeners();
    try {
      return await sl.agendarCita(
        cliente: cliente,
        negocio: negocio,
        servicio: servicio,
        inicio: inicio,
      );
    } on HorarioNoDisponibleException catch (e) {
      _error = '${e.mensaje} Elige otro de los horarios disponibles.';
      _horarioSeleccionado = null;
      await cargarHorarios();
      return null;
    } finally {
      _guardando = false;
      notifyListeners();
    }
  }
}
