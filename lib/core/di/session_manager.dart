import 'package:flutter/foundation.dart';
import '../../domain/entities/usuario.dart';

class SessionManager extends ChangeNotifier {
  Usuario? _usuario;
  Usuario? get usuario => _usuario;
  bool get autenticado => _usuario != null;

  void iniciar(Usuario u) {
    _usuario = u;
    notifyListeners();
  }

  void cerrar() {
    _usuario = null;
    notifyListeners();
  }
}
