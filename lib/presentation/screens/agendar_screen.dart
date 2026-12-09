import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formato.dart';
import '../../domain/entities/negocio.dart';
import '../viewmodels/agendar_viewmodel.dart';

class AgendarScreen extends StatefulWidget {
  final Negocio negocio;
  final Servicio servicio;
  const AgendarScreen({super.key, required this.negocio, required this.servicio});

  @override
  State<AgendarScreen> createState() => _AgendarScreenState();
}

class _AgendarScreenState extends State<AgendarScreen> {
  late final AgendarViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = AgendarViewModel(negocio: widget.negocio, servicio: widget.servicio);
  }

  void _confirmarDialogo() {
    final inicio = _vm.horarioSeleccionado!;
    final fin = inicio.add(Duration(minutes: widget.servicio.duracionMin));
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar cita'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Negocio: ${widget.negocio.nombre}'),
            Text('Servicio: ${widget.servicio.nombre}'),
            Text('Fecha: ${Formato.fechaCorta(inicio)}'),
            Text('Horario: ${Formato.hora(inicio)} - ${Formato.hora(fin)}'),
            Text('Duración: ${widget.servicio.duracionMin} min'),
            Text('Precio: ${Formato.precio(widget.servicio.precio)}'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final cita = await _vm.confirmar();
              if (cita != null && mounted) {
                Navigator.pushReplacementNamed(context, AppRoutes.misCitas);
              }
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hoy = DateTime.now();
    final dias = List.generate(14, (i) => DateTime(hoy.year, hoy.month, hoy.day + i));

    return Scaffold(
      appBar: AppBar(title: const Text('Agendar cita')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListenableBuilder(
          listenable: _vm,
          builder: (context, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.negocio.nombre, style: const TextStyle(color: Color(0xFF0F766E))),
                      Text(widget.servicio.nombre,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Duración: ${widget.servicio.duracionMin} min • Precio: ${Formato.precio(widget.servicio.precio)}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Selecciona una fecha', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SizedBox(
                height: 68,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: dias.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final d = dias[i];
                    final sel = d.day == _vm.fechaSeleccionada.day && d.month == _vm.fechaSeleccionada.month;
                    return ChoiceChip(
                      label: Text('${Formato.diaCorto(d)}\n${d.day}'),
                      selected: sel,
                      onSelected: (_) => _vm.seleccionarFecha(d),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text('Horarios disponibles (${Formato.fechaCorta(_vm.fechaSeleccionada)})',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              if (_vm.error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(_vm.error!, style: const TextStyle(color: Colors.red)),
                ),
              Expanded(
                child: !_vm.esDiaLaboral
                    ? const Center(child: Text('El negocio no abre este día'))
                    : _vm.horariosLibres.isEmpty
                        ? const Center(child: Text('No quedan horarios libres, elige otro día'))
                        : Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _vm.horariosLibres.map((h) {
                              final sel = _vm.horarioSeleccionado == h;
                              return ChoiceChip(
                                label: Text(Formato.hora(h)),
                                selected: sel,
                                onSelected: (_) => _vm.seleccionarHorario(h),
                              );
                            }).toList(),
                          ),
              ),
              FilledButton(
                onPressed: _vm.puedeConfirmar ? _confirmarDialogo : null,
                child: Text(_vm.horarioSeleccionado == null
                    ? 'Selecciona un horario'
                    : 'Agendar a las ${Formato.hora(_vm.horarioSeleccionado!)}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
