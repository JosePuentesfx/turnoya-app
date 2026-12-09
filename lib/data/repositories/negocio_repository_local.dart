import '../../domain/entities/negocio.dart';
import '../../domain/repositories/negocio_repository.dart';
import '../datasources/datos_demo.dart';

class NegocioRepositoryLocal implements NegocioRepository {
  @override
  Future<List<Negocio>> obtenerTodos() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return DatosDemo.negocios;
  }
}
