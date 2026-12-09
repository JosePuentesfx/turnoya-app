import 'package:flutter/material.dart';
import '../../core/di/service_locator.dart';
import '../../core/routes/app_routes.dart';
import '../viewmodels/negocios_viewmodel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _vm = NegociosViewModel();

  @override
  void initState() {
    super.initState();
    _vm.cargar();
  }

  void _cerrarSesion() {
    sl.session.cerrar();
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final nombre = sl.session.usuario?.nombre ?? 'Cliente';
    return Scaffold(
      appBar: AppBar(
        title: const Text('TurnoYa', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.misCitas),
            child: const Text('Mis citas'),
          ),
          TextButton(onPressed: _cerrarSesion, child: const Text('Salir')),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hola, $nombre', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('¿Dónde quieres reservar hoy?', style: TextStyle(color: Color(0xFF64748B))),
            const SizedBox(height: 14),
            TextField(
              onChanged: _vm.buscar,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Buscar negocio o tipo...',
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListenableBuilder(
                listenable: _vm,
                builder: (context, _) {
                  if (_vm.cargando) return const Center(child: CircularProgressIndicator());
                  final lista = _vm.negocios;
                  if (lista.isEmpty) {
                    return const Center(child: Text('No se encontraron negocios'));
                  }
                  return ListView.separated(
                    itemCount: lista.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final n = lista[i];
                      return Card(
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          title: Text(n.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text('${n.tipo} • ${n.direccion}'),
                              const SizedBox(height: 4),
                              Text(n.horarioTexto, style: const TextStyle(color: Color(0xFF0F766E))),
                            ],
                          ),
                          trailing: Text('★ ${n.calificacion}',
                              style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
                          onTap: () => Navigator.pushNamed(context, AppRoutes.negocio, arguments: n),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
