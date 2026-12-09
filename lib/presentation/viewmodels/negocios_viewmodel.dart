import 'package:flutter/foundation.dart';
import '../../core/di/service_locator.dart';
import '../../domain/entities/negocio.dart';

class NegociosViewModel extends ChangeNotifier {
  List<Negocio> _todos = [];
  String _filtro = '';
  bool _cargando = false;

  bool get cargando => _cargando;
  List<Negocio> get negocios {
    if (_filtro.isEmpty) return _todos;
    final q = _filtro.toLowerCase();
    return _todos
        .where((n) => n.nombre.toLowerCase().contains(q) || n.tipo.toLowerCase().contains(q))
        .toList();
  }

  Future<void> cargar() async {
    _cargando = true;
    notifyListeners();
    _todos = await sl.negocioRepository.obtenerTodos();
    _cargando = false;
    notifyListeners();
  }

  void buscar(String query) {
    _filtro = query.trim();
    notifyListeners();
  }
}
