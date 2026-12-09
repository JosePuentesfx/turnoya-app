import '../entities/negocio.dart';

abstract class NegocioRepository {
  Future<List<Negocio>> obtenerTodos();
}
