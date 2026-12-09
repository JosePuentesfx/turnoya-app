import 'package:flutter/material.dart';
import '../../core/di/service_locator.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formato.dart';
import '../../domain/entities/cita.dart';

class AgendaNegocioScreen extends StatefulWidget {
  const AgendaNegocioScreen({super.key});

  @override
  State<AgendaNegocioScreen> createState() => _AgendaNegocioScreenState();
}

class _AgendaNegocioScreenState extends State<AgendaNegocioScreen> {
  bool _vistaSemanal = false;

  Future<void> _cambiarEstado(String citaId, EstadoCita estado) async {
    await sl.citaRepository.actualizarEstado(citaId, estado);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final negId = sl.session.usuario?.negocioId ?? 'neg_1';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda del Negocio'),
        actions: [
          TextButton(
            onPressed: () => setState(() => _vistaSemanal = !_vistaSemanal),
            child: Text(_vistaSemanal ? 'Vista Diaria' : 'Vista Semanal'),
          ),
          TextButton(
            onPressed: () {
              sl.session.cerrar();
              Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
            },
            child: const Text('Salir'),
          ),
        ],
      ),
      body: FutureBuilder<List<Cita>>(
        future: sl.citaRepository.obtenerPorNegocio(negId),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final citas = snap.data!;
          if (citas.isEmpty) return const Center(child: Text('No hay citas registradas'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: citas.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final c = citas[i];
              return Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${Formato.fechaCorta(c.inicio)} • ${Formato.hora(c.inicio)} - ${Formato.hora(c.fin)}',
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          Chip(label: Text(c.estado.name.toUpperCase())),
                        ],
                      ),
                      Text('Cliente: ${c.clienteNombre} • ${c.servicioNombre}'),
                      if (c.estado == EstadoCita.pendiente)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () => _cambiarEstado(c.id, EstadoCita.rechazada),
                              child: const Text('Rechazar', style: TextStyle(color: Colors.red)),
                            ),
                            const SizedBox(width: 8),
                            FilledButton(
                              onPressed: () => _cambiarEstado(c.id, EstadoCita.confirmada),
                              child: const Text('Confirmar'),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
