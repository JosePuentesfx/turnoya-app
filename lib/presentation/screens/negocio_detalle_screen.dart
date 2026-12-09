import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formato.dart';
import '../../domain/entities/negocio.dart';

class NegocioDetalleScreen extends StatelessWidget {
  final Negocio negocio;
  const NegocioDetalleScreen({super.key, required this.negocio});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del negocio')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(negocio.nombre, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(negocio.direccion),
            Text('Horario: ${negocio.horarioTexto}', style: const TextStyle(color: Color(0xFF0F766E))),
            const SizedBox(height: 20),
            const Text('Servicios disponibles', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: negocio.servicios.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final s = negocio.servicios[i];
                  return Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    child: ListTile(
                      title: Text(s.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${s.descripcion}\n${s.duracionMin} min • ${Formato.precio(s.precio)}'),
                      isThreeLine: true,
                      trailing: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.agendar,
                          arguments: AgendarArgs(negocio: negocio, servicio: s),
                        ),
                        child: const Text('Elegir'),
                      ),
                    ),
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
