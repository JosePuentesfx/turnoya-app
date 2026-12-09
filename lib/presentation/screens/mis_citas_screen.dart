import 'package:flutter/material.dart';
import '../../core/di/service_locator.dart';
import '../../core/utils/formato.dart';
import '../../domain/entities/cita.dart';

class MisCitasScreen extends StatelessWidget {
  const MisCitasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cliId = sl.session.usuario?.id ?? 'cli_1';
    return Scaffold(
      appBar: AppBar(title: const Text('Mis citas')),
      body: FutureBuilder<List<Cita>>(
        future: sl.citaRepository.obtenerPorCliente(cliId),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final citas = snap.data!;
          if (citas.isEmpty) return const Center(child: Text('Aún no tienes citas reservadas'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: citas.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) {
              final c = citas[i];
              return Card(
                elevation: 0,
                child: ListTile(
                  title: Text(c.negocioNombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    '${c.servicioNombre} (${c.duracionMin} min)\n'
                    '${Formato.fechaCorta(c.inicio)} • ${Formato.hora(c.inicio)} - ${Formato.hora(c.fin)}\n'
                    'Total: ${Formato.precio(c.precio)}',
                  ),
                  isThreeLine: true,
                  trailing: Chip(label: Text(c.estado.name.toUpperCase())),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
